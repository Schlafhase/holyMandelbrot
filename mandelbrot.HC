Bool BelongsToMandelbrot(I64 sx, I64 sy, F64 scale)
{
  F64 x = 0;
  F64 y = 0;
  F64 x2 = 0;
  F64 y2 = 0;
  for (I64 i = 0; i < 1000; i++)
  {
    y = (x + x) * y + (sy * scale);
    x = x2 - y2 + (sx * scale);
    x2 = x * x;
    y2 = y * y;
    if (x2 + y2 >= 4)
    {
      return False;
    }
  }
  return True;
}

U0 DrawMandelbrot(CTask *task, CDC *dc)
{
  I64 w = task->pix_width;
  I64 h = task->pix_height;

  dc->color = RED;
  for (I64 x = 0; x < w; x++)
  {
    for (I64 y = 0; y < h; y++)
    {
      if (BelongsToMandelbrot(x - (w/2), y - (h/2), 0.1))
      {
        GrCircle(dc, x, y, 1);
      }
    }
  }
}

Fs->draw_it = &DrawMandelbrot;
Refresh;
