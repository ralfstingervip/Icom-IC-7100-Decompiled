; ============================================================================
; Function: sub_5EAC
; Address:  0x00005EAC - 0x00005EDC (size=48 bytes, chunks=1)
; ============================================================================

sub_5EAC:
  00005EAC  1770              extu.l  er0
  00005EAE  79012710          mov.w   #0x2710, r1
  00005EB2  5310              divxu.w r1, er0
  00005EB4  0D81              mov.w   e0, r1
  00005EB6  0D08              mov.w   r0, e0
  00005EB8  0D10              mov.w   r1, r0
  00005EBA  F964              mov.b   #0x64, r1l ; 'd'
  00005EBC  5190              divxu.b r1l, r0
  00005EBE  0C09              mov.b   r0h, r1l
  00005EC0  1751              extu.w  r1
  00005EC2  F00A              mov.b   #0xA, r0h
  00005EC4  5101              divxu.b r0h, r1
  00005EC6  1049              shll.b  #2, r1l
  00005EC8  1049              shll.b  #2, r1l
  00005ECA  0819              add.b   r1h, r1l
  00005ECC  1750              extu.w  r0
  00005ECE  F10A              mov.b   #0xA, r1h
  00005ED0  5110              divxu.b r1h, r0
  00005ED2  1048              shll.b  #2, r0l
  00005ED4  1048              shll.b  #2, r0l
  00005ED6  0880              add.b   r0l, r0h
  00005ED8  0C98              mov.b   r1l, r0l
  00005EDA  5470              rts
