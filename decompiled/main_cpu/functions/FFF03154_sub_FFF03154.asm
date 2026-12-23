; ============================================================================
; Function: sub_FFF03154
; Address:  0xFFF03154 - 0xFFF03186 (size=50 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1CEBE (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF3988C (isr_vec_128) [Code_Near_Call]
;   <- 0xFFF4079E (isr_vec_127) [Code_Near_Call]
; ============================================================================

sub_FFF03154:
  ; XREF IN: 0xFFF1CEBE(Code_Near_Call), 0xFFF3988C(Code_Near_Call), 0xFFF4079E(Code_Near_Call)
  FFF03154  FB2E008108        mov.l   #byte_88100, r2  ; XREF OUT: 0x00088100:byte_88100
  FFF03159  FB3E408008        mov.l   #byte_88040, r3  ; XREF OUT: 0x00088040:byte_88040
  FFF0315E  F02D              bclr    #5, [r2].b
  FFF03160  FB5E608008        mov.l   #byte_88060, r5  ; XREF OUT: 0x00088060:byte_88060
  FFF03165  FB4EA08008        mov.l   #byte_880A0, r4  ; XREF OUT: 0x000880A0:byte_880A0
  FFF0316A  F53510            btst    #5, 10h[r3].b
  FFF0316D  1A                bne.s   loc_FFF03177  ; XREF OUT: 0xFFF03177:loc_FFF03177
  FFF0316E  F55510            btst    #5, 10h[r5].b
  FFF03171  1E                bne.s   loc_FFF03177  ; XREF OUT: 0xFFF03177:loc_FFF03177
  FFF03172  F54510            btst    #5, 10h[r4].b
  FFF03175  2010              beq.b   loc_FFF03185  ; XREF OUT: 0xFFF03185:loc_FFF03185
loc_FFF03177:
  ; XREF IN: 0xFFF0316D(Code_Near_Jump), 0xFFF03171(Code_Near_Jump)
  FFF03177  F13D10            bclr    #5, 10h[r3].b
  FFF0317A  F15D10            bclr    #5, 10h[r5].b
  FFF0317D  F14D10            bclr    #5, 10h[r4].b
  FFF03180  F929339800        mov.w   #98h, 66h[r2]
loc_FFF03185:
  ; XREF IN: 0xFFF03175(Code_Near_Jump)
  FFF03185  02                rts
