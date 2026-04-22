-- bản chất: toán tử = là toán tử đơn trị, chỉ so sánh được với 1 giá trị
-- nguyên nhân: khi ông a có nhiều khóa học, subquery trả về một tập hợp, việc so sánh 1 giá trị với 1 tập hợp bằng toán tử = là sai logic, gây sập hệ thống
-- trong baif này ông a nên sử dụng in để xử lí tập hợp
select title, price
from courses
where price in (select price from courses where instructor_id = 5);