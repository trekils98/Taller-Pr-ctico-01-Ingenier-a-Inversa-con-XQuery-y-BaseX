for $libro in /biblioteca/libro
order by $libro/publicacion descending
return
      <li>{data($libro/titulo)} {if (number($libro/publicacion) > 2022) then " (¡Novedad!)"} - {data($libro/precio)}€ </li>