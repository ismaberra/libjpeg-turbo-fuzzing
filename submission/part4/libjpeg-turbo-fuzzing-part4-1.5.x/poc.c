#include <stdio.h>
#include <stdlib.h>
#include <turbojpeg.h>
#include <jpeglib.h>
#include <string.h>
#include <unistd.h>
#include <errno.h>
#include <ctype.h>
#include <math.h>



//this code was adapted from the stills2dev applicatiion
typedef struct {
  char *fn;
  int width;
  int height;
  int serial;
  unsigned char *data;
}Image;

Image *readjpg(char *fn)
{ 
  FILE *in;
  int i,bytecount;
  Image *res;
  unsigned long location=0;
  unsigned char *ptr;
  struct jpeg_decompress_struct cinfo={0};
  struct jpeg_error_mgr jerr;
  JSAMPROW row_pointer[1];
  in=fopen(fn, "rb");
  res=malloc(sizeof(Image));
  memset(res, 0, sizeof(Image)); 
  cinfo.err = jpeg_std_error(&jerr);
  jpeg_create_decompress(&cinfo);
  jpeg_stdio_src(&cinfo, in);
  jpeg_read_header(&cinfo, true);
  res->width=cinfo.image_width;
  res->height=cinfo.image_height;
  jpeg_start_decompress( &cinfo );
  res->data=malloc(cinfo.output_width * cinfo.output_height * cinfo.num_components );
  row_pointer[0] = (unsigned char *)malloc( cinfo.output_width*cinfo.num_components );
  while( cinfo.output_scanline < res->height )
    {
      jpeg_read_scanlines( &cinfo, row_pointer, 1 );
      for( i=0; i<res->width*cinfo.num_components;i++) 
	res->data[location++] = row_pointer[0][i];
    }
  free(row_pointer[0]);

  if(cinfo.num_components==1)
    {
      bytecount=cinfo.output_width * cinfo.output_height * 3;
      ptr=malloc(bytecount);
      for (i=0;i<bytecount;i++)
	{
	  ptr[i]=res->data[i/3];
	}
      free(res->data);
      res->data=ptr;
    }
  fclose(in);
  res->fn=strdup(fn);
  //The crash occurs here
  jpeg_finish_decompress(&cinfo);
  return res;
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <input.jpg>\n", argv[0]);
        return 1;
    }
    readjpg(argv[1]);
    return 0;
  }
