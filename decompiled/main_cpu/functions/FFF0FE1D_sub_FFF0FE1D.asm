; ============================================================================
; Function: sub_FFF0FE1D
; Address:  0xFFF0FE1D - 0xFFF0FE5C (size=63 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F64C (sub_FFF0F487) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF4B361 (sub_FFF4B361) [Code_Near_Call]
;   -> 0xFFF4B3A5 (sub_FFF4B3A5) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF0FE1D:
  ; XREF IN: 0xFFF0F64C(Code_Near_Call)
  FFF0FE1D  7EA6              push.l  r6
  FFF0FE1F  EF16              mov.l   r1, r6
  FFF0FE21  66E1              mov.l   #0Eh, r1
  FFF0FE23  39930F            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0FE26  39930F            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0FE29  39C50F            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0FE2C  6101              cmp     #0, r1
  FFF0FE2E  202B              beq.b   loc_FFF0FE59  ; XREF OUT: 0xFFF0FE59:loc_FFF0FE59
  FFF0FE30  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FE36  5B66              movu.b  r6, r6
  FFF0FE38  F457              btst    #7, [r5].b
  FFF0FE3A  FCDB12            scgeu.l r1
  FFF0FE3D  6602              mov.l   #0, r2
  FFF0FE3F  6166              cmp     #6, r6
  FFF0FE41  1E                bne.s   loc_FFF0FE47  ; XREF OUT: 0xFFF0FE47:loc_FFF0FE47
  FFF0FE42  051FB503          bsr.a   sub_FFF4B361  ; XREF OUT: 0xFFF4B361:sub_FFF4B361
  FFF0FE46  0D                bra.s   loc_FFF0FE4B  ; XREF OUT: 0xFFF0FE4B:loc_FFF0FE4B
loc_FFF0FE47:
  ; XREF IN: 0xFFF0FE41(Code_Near_Jump)
  FFF0FE47  055EB503          bsr.a   sub_FFF4B3A5  ; XREF OUT: 0xFFF4B3A5:sub_FFF4B3A5
loc_FFF0FE4B:
  ; XREF IN: 0xFFF0FE46(Code_Near_Jump)
  FFF0FE4B  6101              cmp     #0, r1
  FFF0FE4D  1C                bne.s   loc_FFF0FE51  ; XREF OUT: 0xFFF0FE51:loc_FFF0FE51
  FFF0FE4E  3997F5            bsr.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF0FE51:
  ; XREF IN: 0xFFF0FE4D(Code_Near_Jump)
  FFF0FE51  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0FE57  F054              bset    #4, [r5].b
loc_FFF0FE59:
  ; XREF IN: 0xFFF0FE2E(Code_Near_Jump)
  FFF0FE59  3F6601            rtsd    #4, r6-r6
