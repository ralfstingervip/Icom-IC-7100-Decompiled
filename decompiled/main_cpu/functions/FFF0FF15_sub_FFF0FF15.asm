; ============================================================================
; Function: sub_FFF0FF15
; Address:  0xFFF0FF15 - 0xFFF0FF68 (size=83 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F68D (sub_FFF0F487) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Jump]
;   -> 0xFFF0FE8B (sub_FFF0FE8B) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF0FF15:
  ; XREF IN: 0xFFF0F68D(Code_Near_Call)
  FFF0FF15  66E1              mov.l   #0Eh, r1
  FFF0FF17  399F0E            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0FF1A  399F0E            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0FF1D  39D10E            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0FF20  6101              cmp     #0, r1
  FFF0FF22  2045              beq.b   loc_FFF0FF67  ; XREF OUT: 0xFFF0FF67:loc_FFF0FF67
  FFF0FF24  05111E00          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF0FF28  6101              cmp     #0, r1
  FFF0FF2A  15                beq.s   loc_FFF0FF2F  ; XREF OUT: 0xFFF0FF2F:loc_FFF0FF2F
  FFF0FF2B  04101B00          bra.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
loc_FFF0FF2F:
  ; XREF IN: 0xFFF0FF2A(Code_Near_Jump)
  FFF0FF2F  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FF35  F457              btst    #7, [r5].b
  FFF0FF37  FCDB52            scgeu.l r5
  FFF0FF3A  6040              sub     #4, sp
  FFF0FF3C  C305              mov.b   r5, 4+var_4[sp]
  FFF0FF3E  FB52598D0000      mov.l   #byte_8D59, r5  ; XREF OUT: 0x00008D59:byte_8D59
  FFF0FF44  5854              movu.b  [r5], r4
  FFF0FF46  FB120EC10000      mov.l   #byte_C10E, r1  ; XREF OUT: 0x0000C10E:byte_C10E
  FFF0FF4C  66F3              mov.l   #0Fh, r3
  FFF0FF4E  6602              mov.l   #0, r2
  FFF0FF50  393BFF            bsr.w   sub_FFF0FE8B  ; XREF OUT: 0xFFF0FE8B:sub_FFF0FE8B
  FFF0FF53  6240              add     #4, sp
  FFF0FF55  6101              cmp     #0, r1
  FFF0FF57  200D              beq.b   loc_FFF0FF64  ; XREF OUT: 0xFFF0FF64:loc_FFF0FF64
  FFF0FF59  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0FF5F  F056              bset    #6, [r5].b
  FFF0FF61  F054              bset    #4, [r5].b
  FFF0FF63  02                rts
loc_FFF0FF64:
  ; XREF IN: 0xFFF0FF57(Code_Near_Jump)
  FFF0FF64  3881F4            bra.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF0FF67:
  ; XREF IN: 0xFFF0FF22(Code_Near_Jump)
  FFF0FF67  02                rts
