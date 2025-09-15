select br.borrow_id, m.name as members, b.title, datediff(day, br.borrow_date, br.return_date) as duration_date
from borrowings br
join books b on br.book_id = b.book_id
join members m on br.member_id = m.member_id
where br.return_date is not null
order by br.borrow_id asc;


select genre
from (select b.genre, datediff(day, br.borrow_date, br.return_date) as duration_date
from borrowings br
join books b on br.book_id = b.book_id
where br.return_date is not null) as b
group by genre;
