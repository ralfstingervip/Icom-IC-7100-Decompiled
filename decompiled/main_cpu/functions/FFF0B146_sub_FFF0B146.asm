; ============================================================================
; Function: sub_FFF0B146
; Address:  0xFFF0B146 - 0xFFF0B1DC (size=150 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF073D9 (sub_FFF073D9) [Code_Near_Call]
;   -> 0xFFF0738E (sub_FFF0738E) [Code_Near_Call]
;   -> 0xFFF2AF36 (sub_FFF2AF36) [Code_Near_Call]
;   -> 0xFFF2B1CD (sub_FFF2B1CD) [Code_Near_Call]
;   -> 0xFFF2AF64 (sub_FFF2AF64) [Code_Near_Call]
;   -> 0xFFF0AB3C (sub_FFF0AB3C) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF0B146:
  ; XREF IN: 0xFFF7DAF8(Data_Offset)
  FFF0B146  6E69              pushm   r6-r9
  FFF0B148  7100A4            add     #-5Ch, sp, sp
  FFF0B14B  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0B151  B0CD              movu.b  3[r4], r5
  FFF0B153  EF17              mov.l   r1, r7
  FFF0B155  FD2075            mov.b   r5, [r7+]
  FFF0B158  714103            add     #3, r4, r1
  FFF0B15B  397EC2            bsr.w   sub_FFF073D9  ; XREF OUT: 0xFFF073D9:sub_FFF073D9
  FFF0B15E  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0B164  B145              movu.b  4[r4], r5
  FFF0B166  6011              sub     #1, r1
  FFF0B168  FD2075            mov.b   r5, [r7+]
  FFF0B16B  B14D              movu.b  5[r4], r5
  FFF0B16D  5B19              movu.b  r1, r9
  FFF0B16F  FD2075            mov.b   r5, [r7+]
  FFF0B172  714104            add     #4, r4, r1
  FFF0B175  3919C2            bsr.w   sub_FFF0738E  ; XREF OUT: 0xFFF0738E:sub_FFF0738E
  FFF0B178  EF18              mov.l   r1, r8
  FFF0B17A  EF91              mov.l   r9, r1
  FFF0B17C  EF82              mov.l   r8, r2
  FFF0B17E  05B8FD01          bsr.a   sub_FFF2AF36  ; XREF OUT: 0xFFF2AF36:sub_FFF2AF36
  FFF0B182  6101              cmp     #0, r1
  FFF0B184  11                beq.s   loc_FFF0B18D  ; XREF OUT: 0xFFF0B18D:loc_FFF0B18D
  FFF0B185  7545FF            mov.l   #-1, r5
  FFF0B188  FD2075            mov.b   r5, [r7+]
  FFF0B18B  2E4C              bra.b   loc_FFF0B1D7  ; XREF OUT: 0xFFF0B1D7:loc_FFF0B1D7
loc_FFF0B18D:
  ; XREF IN: 0xFFF0B184(Code_Near_Jump)
  FFF0B18D  EF03              mov.l   sp, r3
  FFF0B18F  EF91              mov.l   r9, r1
  FFF0B191  EF82              mov.l   r8, r2
  FFF0B193  053A0002          bsr.a   sub_FFF2B1CD  ; XREF OUT: 0xFFF2B1CD:sub_FFF2B1CD
  FFF0B197  F406              btst    #6, [sp].b
  FFF0B199  FCDB62            scgeu.l r6
  FFF0B19C  EF91              mov.l   r9, r1
  FFF0B19E  EF82              mov.l   r8, r2
  FFF0B1A0  6C46              shll    #4, r6
  FFF0B1A2  05C2FD01          bsr.a   sub_FFF2AF64  ; XREF OUT: 0xFFF2AF64:sub_FFF2AF64
  FFF0B1A6  4B16              add     r1, r6
  FFF0B1A8  C376              mov.b   r6, [r7]
  FFF0B1AA  710201            add     #5Ch+var_5B, sp, r2
  FFF0B1AD  717101            add     #1, r7, r1
  FFF0B1B0  398CF9            bsr.w   sub_FFF0AB3C  ; XREF OUT: 0xFFF0AB3C:sub_FFF0AB3C
  FFF0B1B3  710225            add     #5Ch+var_37, sp, r2
  FFF0B1B6  3986F9            bsr.w   sub_FFF0AB3C  ; XREF OUT: 0xFFF0AB3C:sub_FFF0AB3C
  FFF0B1B9  710249            add     #5Ch+var_13, sp, r2
  FFF0B1BC  754310            mov.l   #10h, r3
  FFF0B1BF  EF16              mov.l   r1, r6
  FFF0B1C1  EF17              mov.l   r1, r7
  FFF0B1C3  7F8F              smovf
  FFF0B1C5  7544FF            mov.l   #-1, r4
  FFF0B1C8  7543FC            mov.l   #-4, r3
  FFF0B1CB  754210            mov.l   #10h, r2
  FFF0B1CE  EF71              mov.l   r7, r1
  FFF0B1D0  0583CE01          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF0B1D4  716710            add     #10h, r6, r7
loc_FFF0B1D7:
  ; XREF IN: 0xFFF0B18B(Code_Near_Jump)
  FFF0B1D7  EF71              mov.l   r7, r1
  FFF0B1D9  3F691B            rtsd    #6Ch, r6-r9
