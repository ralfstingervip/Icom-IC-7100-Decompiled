; ============================================================================
; Function: sub_FFF69CA2
; Address:  0xFFF69CA2 - 0xFFF69D19 (size=119 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A309 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF661CF (sub_FFF661CF) [Code_Near_Call]
;   -> 0xFFF6B70A (sub_FFF6B70A) [Code_Near_Call]
; ============================================================================

sub_FFF69CA2:
  ; XREF IN: 0xFFF6A309(Code_Near_Call)
  FFF69CA2  6E67              pushm   r6-r7
  FFF69CA4  FB72581C0100      mov.l   #byte_11C58, r7  ; XREF OUT: 0x00011C58:byte_11C58
  FFF69CAA  5B15              movu.b  r1, r5
  FFF69CAC  C371              mov.b   r1, [r7]
  FFF69CAE  75553A            cmp     #3Ah, r5 ; ':'
  FFF69CB1  2163              bne.b   loc_FFF69D14  ; XREF OUT: 0xFFF69D14:loc_FFF69D14
  FFF69CB3  051CC5FF          bsr.a   sub_FFF661CF  ; XREF OUT: 0xFFF661CF:sub_FFF661CF
  FFF69CB7  6101              cmp     #0, r1
  FFF69CB9  205B              beq.b   loc_FFF69D14  ; XREF OUT: 0xFFF69D14:loc_FFF69D14
  FFF69CBB  FB66FF            mov.l   #-1, r6
  FFF69CBE  FB128D220000      mov.l   #byte_228D, r1  ; XREF OUT: 0x0000228D:byte_228D
  FFF69CC4  FB2280880000      mov.l   #byte_8880, r2  ; XREF OUT: 0x00008880:byte_8880
  FFF69CCA  EF63              mov.l   r6, r3
  FFF69CCC  7F87              smovu
  FFF69CCE  FB12A1220000      mov.l   #byte_22A1, r1  ; XREF OUT: 0x000022A1:byte_22A1
  FFF69CD4  FB2294880000      mov.l   #byte_8894, r2  ; XREF OUT: 0x00008894:byte_8894
  FFF69CDA  EF63              mov.l   r6, r3
  FFF69CDC  7F87              smovu
  FFF69CDE  FB12B6220000      mov.l   #byte_22B6, r1  ; XREF OUT: 0x000022B6:byte_22B6
  FFF69CE4  FB22D81A0000      mov.l   #byte_1AD8, r2  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF69CEA  EF63              mov.l   r6, r3
  FFF69CEC  7F87              smovu
  FFF69CEE  FB42BE880000      mov.l   #byte_88BE, r4  ; XREF OUT: 0x000088BE:byte_88BE
  FFF69CF4  5C45              movu.w  [r4], r5
  FFF69CF6  FB3284220000      mov.l   #byte_2284, r3  ; XREF OUT: 0x00002284:byte_2284
  FFF69CFC  6015              sub     #1, r5
  FFF69CFE  D345              mov.w   r5, [r4]
  FFF69D00  FB42D81A0000      mov.l   #byte_1AD8, r4  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF69D06  BACD              movu.w  16h[r4], r5
  FFF69D08  F87400            mov.b   #0, [r7]
  FFF69D0B  90B5              mov.w   r5, 4[r3]
  FFF69D0D  6A25              shar    #2, r5
  FFF69D0F  90BD              mov.w   r5, 6[r3]
  FFF69D11  39F919            bsr.w   sub_FFF6B70A  ; XREF OUT: 0xFFF6B70A:sub_FFF6B70A
loc_FFF69D14:
  ; XREF IN: 0xFFF69CB1(Code_Near_Jump), 0xFFF69CB9(Code_Near_Jump)
  FFF69D14  5871              movu.b  [r7], r1
  FFF69D16  3F6702            rtsd    #8, r6-r7
