use pizza_db;
show tables;


# Basic level
# 1. retrieve the total number of orders placed.
select count(distinct order_id) from orders;

# 2. calculate the total revenue generated from pizza sales.
select sum(order_details.quantity * pizzas.price) from order_details 
join pizzas on order_details.pizza_id = pizzas.pizza_id;

# 3. identify the highest-priced pizza.
select pizza_types.name, pizzas.price from pizzas join pizza_types
 on pizzas.pizza_type_id = pizza_types.pizza_type_id 
 order by pizzas.price desc limit 1;
 
 # 4. identify the most common pizza size ordered.
 select pizzas.size, sum(order_details.quantity) 
 from order_details join pizzas on order_details.pizza_id = pizzas.pizza_id 
 group by pizzas.size order by sum(order_details.quantity) desc limit 1;
 
 # 5. list the top 5 most ordered pizza types along with their quantities.
 select pizza_types.name, sum(order_details.quantity) 
 from order_details join pizzas on order_details.pizza_id = pizzas.pizza_id join pizza_types 
 on pizzas.pizza_type_id = pizza_types.pizza_type_id
 group by pizza_types.name order by sum(order_details.quantity) desc limit 5;
 
 # Intermediate level
 # 1. join the necessary tables to find the total quantity of each pizza category ordered.
 select pizza_types.category, sum(order_details.quantity) from order_details
 join pizzas on order_details.pizza_id = pizzas.pizza_id join pizza_types 
 on pizzas.pizza_type_id = pizza_types.pizza_type_id 
 group by pizza_types.category;
 
 # 2. determine the distribution of orders by hour of the day.
 select hour(time) as order_hour, count(order_id) 
 from orders group by hour(time) order by order_hour;
 
 # 3. join relevant tables to find the category-wise distribution of pizzas.
 select category, count(*) from pizza_types group by category;
 
 # 4. group the orders by date and calculate the average number of pizzas ordered per day.
 select orders.date, sum(order_details.quantity) from orders join order_details 
 on orders.order_id = order_details.order_id group by orders.date;
 
 # 5. determine the top 3 most ordered pizza types based on revenue.
 select pizza_types.name, sum(order_details.quantity * pizzas.price) as revenue
 from order_details join pizzas on order_details.pizza_id = pizzas.pizza_id join pizza_types on pizzas.pizza_type_id = pizza_types.pizza_type_id
 group by pizza_types.name order by revenue desc limit 3;
 
 
 # Advanced level
 # 1. calculate the percentage contribution of each pizza type to total revenue.
 select pizza_types.name, sum(order_details.quantity * pizzas.price) / 
 (select sum(order_details.quantity * pizzas.price) from order_details join pizzas on order_details.pizza_id = pizzas.pizza_id) * 100 as percentage from order_details join pizzas on order_details.pizza_id = pizzas.pizza_id join pizza_types on pizzas.pizza_type_id = pizza_types.pizza_type_id 
 group by pizza_types.name;
 
 # 2. analyze the cumulative revenue generated over time.
 select orders.date, sum(order_details.quantity * pizzas.price) 
 as revenue, sum(sum(order_details.quantity * pizzas.price)) over (order by orders.date) as cumulative_revenue from orders join order_details on orders.order_id = order_details.order_id join pizzas on order_details.pizza_id = pizzas.pizza_id 
 group by orders.date order by orders.date;
 
 # 3. determine the top 3 most ordered pizza types based on revenue for each pizza category.
 select category, name, revenue from
(select pizza_types.category, pizza_types.name, sum(order_details.quantity * pizzas.price) as revenue,
dense_rank() over (partition by pizza_types.category order by sum(order_details.quantity * pizzas.price) desc) as rnk
from order_details
join pizzas on order_details.pizza_id = pizzas.pizza_id
join pizza_types on pizzas.pizza_type_id = pizza_types.pizza_type_id
group by pizza_types.category, pizza_types.name) as t
where rnk <= 3
order by category, revenue desc;