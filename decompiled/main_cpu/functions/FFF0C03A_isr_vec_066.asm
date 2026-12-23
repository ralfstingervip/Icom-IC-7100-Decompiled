; ============================================================================
; Function: isr_vec_066
; Address:  0xFFF0C03A - 0xFFF0C0E9 (size=175 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00108 (non-func) [Code_Near_Jump]
; ============================================================================

isr_vec_066:
  ; XREF IN: 0xFFF00108(Code_Near_Jump)
  FFF0C03A  FB22F8AA0000      mov.l   #byte_AAF8, r2  ; XREF OUT: 0x0000AAF8:byte_AAF8
  FFF0C040  5825              movu.b  [r2], r5
  FFF0C042  6125              cmp     #2, r5
  FFF0C044  2110              bne.b   loc_FFF0C054  ; XREF OUT: 0xFFF0C054:loc_FFF0C054
  FFF0C046  FB5E03C008        mov.l   #byte_8C003, r5  ; XREF OUT: 0x0008C003:byte_8C003
  FFF0C04B  F55440            btst    #4, 40h[r5].b
  FFF0C04E  3B9700            bne.w   loc_FFF0C0E5  ; XREF OUT: 0xFFF0C0E5:loc_FFF0C0E5
  FFF0C051  388700            bra.w   loc_FFF0C0D8  ; XREF OUT: 0xFFF0C0D8:loc_FFF0C0D8
loc_FFF0C054:
  ; XREF IN: 0xFFF0C044(Code_Near_Jump)
  FFF0C054  FB3E007008        mov.l   #ICU_IR_BASE, r3  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0C059  6135              cmp     #3, r5
  FFF0C05B  2158              bne.b   loc_FFF0C0B3  ; XREF OUT: 0xFFF0C0B3:loc_FFF0C0B3
  FFF0C05D  FB5E03C008        mov.l   #byte_8C003, r5  ; XREF OUT: 0x0008C003:byte_8C003
  FFF0C062  F55440            btst    #4, 40h[r5].b
  FFF0C065  2073              beq.b   loc_FFF0C0D8  ; XREF OUT: 0xFFF0C0D8:loc_FFF0C0D8
  FFF0C067  FB523B8A0000      mov.l   #byte_8A3B, r5  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF0C06D  F457              btst    #7, [r5].b
  FFF0C06F  FCDB52            scgeu.l r5
  FFF0C072  2129              bne.b   loc_FFF0C09B  ; XREF OUT: 0xFFF0C09B:loc_FFF0C09B
  FFF0C074  FB42428A0000      mov.l   #byte_8A42, r4  ; XREF OUT: 0x00008A42:byte_8A42
  FFF0C07A  F84400            mov.b   #0, [r4]
  FFF0C07D  FB4E308108        mov.l   #byte_88130, r4  ; XREF OUT: 0x00088130:byte_88130
  FFF0C082  B8CD              movu.w  6[r4], r5
  FFF0C084  72557001          add     #170h, r5, r5
  FFF0C088  9145              mov.w   r5, 8[r4]
  FFF0C08A  FB5E008108        mov.l   #byte_88100, r5  ; XREF OUT: 0x00088100:byte_88100
  FFF0C08F  F13875            bclr    #0, 75h[r3].b
  FFF0C092  F2350E02          bset    #5, 20Eh[r3].b
  FFF0C096  F14004            bset    #0, 4[r4].b
  FFF0C099  F052              bset    #2, [r5].b
loc_FFF0C09B:
  ; XREF IN: 0xFFF0C072(Code_Near_Jump)
  FFF0C09B  FA34521270        mov.b   #70h, 1252h[r3] ; 'p'
  FFF0C0A0  F82403            mov.b   #3, [r2]
  FFF0C0A3  F138DF            bclr    #0, 0DFh[r3].b
  FFF0C0A6  F2371B02          bset    #7, 21Bh[r3].b
  FFF0C0AA  F138DE            bclr    #0, 0DEh[r3].b
  FFF0C0AD  F2361B02          bset    #6, 21Bh[r3].b
  FFF0C0B1  2E27              bra.b   loc_FFF0C0D8  ; XREF OUT: 0xFFF0C0D8:loc_FFF0C0D8
loc_FFF0C0B3:
  ; XREF IN: 0xFFF0C05B(Code_Near_Jump)
  FFF0C0B3  FB52BE8A0000      mov.l   #byte_8ABE, r5  ; XREF OUT: 0x00008ABE:byte_8ABE
  FFF0C0B9  F057              bset    #7, [r5].b
  FFF0C0BB  FB42428A0000      mov.l   #byte_8A42, r4  ; XREF OUT: 0x00008A42:byte_8A42
  FFF0C0C1  F84400            mov.b   #0, [r4]
  FFF0C0C4  FB4E308108        mov.l   #byte_88130, r4  ; XREF OUT: 0x00088130:byte_88130
  FFF0C0C9  B8CD              movu.w  6[r4], r5
  FFF0C0CB  72557001          add     #170h, r5, r5
  FFF0C0CF  9145              mov.w   r5, 8[r4]
  FFF0C0D1  F13875            bclr    #0, 75h[r3].b
  FFF0C0D4  F2350E02          bset    #5, 20Eh[r3].b
loc_FFF0C0D8:
  ; XREF IN: 0xFFF0C051(Code_Near_Jump), 0xFFF0C065(Code_Near_Jump), 0xFFF0C0B1(Code_Near_Jump)
  FFF0C0D8  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF0C0DD  F15842            bclr    #0, 42h[r5].b
  FFF0C0E0  F25A0802          bclr    #2, 208h[r5].b
  FFF0C0E4  02                rts
loc_FFF0C0E5:
  ; XREF IN: 0xFFF0C04E(Code_Near_Jump)
  FFF0C0E5  F82403            mov.b   #3, [r2]
  FFF0C0E8  02                rts
