; ============================================================================
; Function: sub_5E94
; Address:  0x00005E94 - 0x00005EAC (size=24 bytes, chunks=1)
; ============================================================================

sub_5E94:
  00005E94  1750              extu.w  r0
  00005E96  F90A              mov.b   #0xA, r1l
  00005E98  5190              divxu.b r1l, r0
  00005E9A  0C01              mov.b   r0h, r1h
  00005E9C  1750              extu.w  r0
  00005E9E  5190              divxu.b r1l, r0
  00005EA0  1040              shll.b  #2, r0h
  00005EA2  1040              shll.b  #2, r0h
  00005EA4  0801              add.b   r0h, r1h
  00005EA6  0C80              mov.b   r0l, r0h
  00005EA8  0C18              mov.b   r1h, r0l
  00005EAA  5470              rts
