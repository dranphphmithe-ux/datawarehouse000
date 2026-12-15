import streamlit as st
import pandas as pd
import numpy as np
import duckdb

st.set_page_config(page_title="คลังข้อมูล Northwind", layout="wide")

def query(sql):
    with duckdb.connect('northwind.duckdb', read_only=True) as con:
        return con.execute(sql).df()

# --- 1. ส่วนหัวข้อเดิมของคุณ ---
st.title(':red[Hallo world] :This is my first streamlit: :rainbow-background[นายดรัณภพ มีเท]    \n**ID : :rainbow[683020053-1]**')
st.divider()

# --- 2. ส่วนหัวข้อหลัก (คุมโทนเขียวมรกตให้เข้ากับธีม) ---
st.title(":green-background[:green[📊 คลังข้อมูล Northwind]]")

tab1, tab2, tab3 = st.tabs([
    "🗂️ 1. ตารางในคลัง", 
    "🔍 2. ดูข้อมูลในตาราง", 
    "💰 3. สรุปยอดขาย"
])

# ==========================================
# แท็บที่ 1: ตารางในคลังข้อมูล
# ==========================================
with tab1:
    st.subheader(":green[ตารางในคลังข้อมูลทั้งหมด]")

    tables = query("""
        select 
            replace(t.table_schema, 'main_', '') as schema,
            t.table_schema as actual_schema,
            t.table_name as "table",
            t.table_type as type,
            count(c.column_name) as columns
        from information_schema.tables t
        left join information_schema.columns c
            on t.table_schema = c.table_schema 
            and t.table_name = c.table_name
        where replace(t.table_schema, 'main_', '') in ('raw', 'staging', 'warehouse')
        group by t.table_schema, t.table_name, t.table_type
        order by 
            case replace(t.table_schema, 'main_', '')
                when 'raw' then 1
                when 'staging' then 2
                when 'warehouse' then 3
            end,
            t.table_name
    """)

    row_counts = []
    for actual_schema, table in zip(tables['actual_schema'], tables['table']):
        res = query(f'select count(*) as n from "{actual_schema}"."{table}"')
        row_counts.append(res['n'][0])

    display_tables = tables[['schema', 'table', 'type', 'columns']].copy()
    display_tables.insert(3, 'rows', row_counts)

    col1, col2, col3 = st.columns(3)
    col1.metric(":orange[📦 schema raw]", f"{len(display_tables[display_tables['schema'] == 'raw'])} ตาราง", border=True)
    col2.metric(":blue[⚙️ schema staging]", f"{len(display_tables[display_tables['schema'] == 'staging'])} ตาราง", border=True)
    col3.metric(":green[🏢 schema warehouse]", f"{len(display_tables[display_tables['schema'] == 'warehouse'])} ตาราง", border=True)

    st.dataframe(display_tables, hide_index=True, use_container_width=True, height=900)

# ==========================================
# แท็บที่ 2: ดูข้อมูลในตาราง (แสดงทั้งหมดทุกแถว)
# ==========================================
with tab2:
    st.subheader(":green[เลือกดูข้อมูลในแต่ละตาราง]")
    
    c1, c2 = st.columns(2)
    with c1:
        selected_schema = st.selectbox("เลือก Schema", ['raw', 'staging', 'warehouse'])
    with c2:
        filtered = tables[tables['schema'] == selected_schema]
        table_list = filtered['table'].tolist()
        selected_table = st.selectbox("เลือกตาราง", table_list)

    if selected_table:
        real_schema = filtered[filtered['table'] == selected_table]['actual_schema'].values[0]
        df_all = query(f'select * from "{real_schema}"."{selected_table}"')
        st.success(f"📋 กำลังแสดงข้อมูลทั้งหมดจาก **{selected_schema}.{selected_table}** (รวมทั้งหมด **{len(df_all):,}** แถว)")
        st.dataframe(df_all, hide_index=True, use_container_width=True)

# ==========================================
# แท็บที่ 3: สรุปยอดขาย (Warehouse)
# ==========================================
with tab3:
    st.subheader(":green[สรุปยอดขาย (Warehouse)]")
    
    wh_schema = tables[tables['schema'] == 'warehouse']['actual_schema'].values[0] if len(tables[tables['schema'] == 'warehouse']) > 0 else 'warehouse'

    kpi = query(f"""
        select 
            count(distinct order_id) as total_orders,
            sum(quantity) as total_qty,
            round(sum(net_amount), 2) as total_revenue
        from "{wh_schema}".fact_sales
    """)

    m1, m2, m3 = st.columns(3)
    m1.metric(":green[💵 ยอดขายรวมทั้งหมด]", f"${kpi['total_revenue'][0]:,.2f}", border=True)
    m2.metric(":blue[🧾 จำนวนออเดอร์ทั้งหมด]", f"{kpi['total_orders'][0]:,} ออเดอร์", border=True)
    m3.metric(":orange[📦 จำนวนสินค้าที่ขายได้]", f"{kpi['total_qty'][0]:,} ชิ้น", border=True)

    st.subheader(":green[ยอดขายแยกตามหมวดหมู่สินค้า (Category)]")
    sales_by_cat = query(f"""
        select 
            p.category as "หมวดหมู่สินค้า",
            round(sum(f.net_amount), 2) as "ยอดขายรวม"
        from "{wh_schema}".fact_sales f
        join "{wh_schema}".dim_product p on f.product_key = p.product_key
        group by p.category
        order by "ยอดขายรวม" desc
    """)
    
    col_chart, col_table = st.columns([2, 1])
    with col_chart:
        st.bar_chart(sales_by_cat, x="หมวดหมู่สินค้า", y="ยอดขายรวม", color="#10B981")
    with col_table:
        st.dataframe(sales_by_cat, hide_index=True, use_container_width=True)