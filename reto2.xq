for $libro in /biblioteca/libro
let $nombre := $libro/autor
group by $nombre
let $cantidad := count(/biblioteca/libro[autor = $nombre]) 
where $cantidad > 1
return
  <resultado>{data($nombre)} - Total: {$cantidad} Libros</resultado>
