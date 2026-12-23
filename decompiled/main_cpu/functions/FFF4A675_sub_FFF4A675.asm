; ============================================================================
; Function: sub_FFF4A675
; Address:  0xFFF4A675 - 0xFFF4A6F7 (size=130 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF47BE9 (sub_FFF47B13) [Code_Near_Call]
;   <- 0xFFF49BC0 (sub_FFF499A6) [Code_Near_Call]
;   <- 0xFFF4AF96 (sub_FFF4AF8A) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF489EB (sub_FFF489EB) [Code_Near_Call]
;   -> 0xFFF489F6 (sub_FFF489F6) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
;   -> 0xFFF4A428 (sub_FFF4A428) [Code_Near_Call]
;   -> 0xFFF4A49F (sub_FFF4A49F) [Code_Near_Call]
;   -> 0xFFF4A521 (sub_FFF4A521) [Code_Near_Call]
;   -> 0xFFF6DA85 (sub_FFF6DA85) [Code_Near_Call]
; ============================================================================

sub_FFF4A675:
  ; XREF IN: 0xFFF47BE9(Code_Near_Call), 0xFFF49BC0(Code_Near_Call), 0xFFF4AF96(Code_Near_Call)
  FFF4A675  7100A4            add     #-5Ch, sp, sp
  FFF4A678  057FB6FE          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF4A67C  EF01              mov.l   sp, r1
  FFF4A67E  396DE3            bsr.w   sub_FFF489EB  ; XREF OUT: 0xFFF489EB:sub_FFF489EB
  FFF4A681  71010C            add     #5Ch+var_50, sp, r1
  FFF4A684  3972E3            bsr.w   sub_FFF489F6  ; XREF OUT: 0xFFF489F6:sub_FFF489F6
  FFF4A687  058DB6FE          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF4A68B  EF02              mov.l   sp, r2
  FFF4A68D  710118            add     #5Ch+var_44, sp, r1
  FFF4A690  3998FD            bsr.w   sub_FFF4A428  ; XREF OUT: 0xFFF4A428:sub_FFF4A428
  FFF4A693  71020C            add     #5Ch+var_50, sp, r2
  FFF4A696  71011C            add     #5Ch+var_40, sp, r1
  FFF4A699  3906FE            bsr.w   sub_FFF4A49F  ; XREF OUT: 0xFFF4A49F:sub_FFF4A49F
  FFF4A69C  FB42A00B0000      mov.l   #byte_BA0, r4  ; XREF OUT: 0x00000BA0:byte_BA0
  FFF4A6A2  FB52BF0B0000      mov.l   #byte_BBF, r5  ; XREF OUT: 0x00000BBF:byte_BBF
  FFF4A6A8  E5400A08          mov.l   28h[r4], 5Ch+var_3C[sp]
  FFF4A6AC  D5401112          mov.w   22h[r4], 5Ch+var_38[sp]
  FFF4A6B0  D5401213          mov.w   24h[r4], 5Ch+var_36[sp]
  FFF4A6B4  C45028            mov.b   [r5], 5Ch+var_34[sp]
  FFF4A6B7  C5500129          mov.b   1[r5], 5Ch+var_33[sp]
  FFF4A6BB  FB12BD0B0000      mov.l   #byte_BBD, r1  ; XREF OUT: 0x00000BBD:byte_BBD
  FFF4A6C1  3960FE            bsr.w   sub_FFF4A521  ; XREF OUT: 0xFFF4A521:sub_FFF4A521
  FFF4A6C4  C7012A            mov.b   r1, 5Ch+var_32[sp]
  FFF4A6C7  71032B            add     #5Ch+var_31, sp, r3
  FFF4A6CA  FB429B0B0000      mov.l   #byte_B9B, r4  ; XREF OUT: 0x00000B9B:byte_B9B
  FFF4A6D0  E043              mov.l   [r4], [r3]
  FFF4A6D2  71012F            add     #5Ch+var_2D, sp, r1
  FFF4A6D5  FB22CC0B0000      mov.l   #byte_BCC, r2  ; XREF OUT: 0x00000BCC:byte_BCC
  FFF4A6DB  75432B            mov.l   #2Bh, r3 ; '+'
  FFF4A6DE  7F8F              smovf
  FFF4A6E0  710218            add     #5Ch+var_44, sp, r2
  FFF4A6E3  FB126AEA0000      mov.l   #byte_EA6A, r1  ; XREF OUT: 0x0000EA6A:byte_EA6A
  FFF4A6E9  754342            mov.l   #42h, r3 ; 'B'
  FFF4A6EC  7F8F              smovf
  FFF4A6EE  710118            add     #5Ch+var_44, sp, r1
  FFF4A6F1  05943302          bsr.a   sub_FFF6DA85  ; XREF OUT: 0xFFF6DA85:sub_FFF6DA85
  FFF4A6F5  6717              rtsd    #17h
