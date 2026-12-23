; ============================================================================
; Function: sub_FFF43139
; Address:  0xFFF43139 - 0xFFF43156 (size=29 bytes, chunks=1)
; Callers (19):
;   <- 0xFFF09946 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0B3E2 (sub_FFF0B2CD) [Code_Near_Call]
;   <- 0xFFF1C0D6 (sub_FFF1C0A5) [Code_Near_Call]
;   <- 0xFFF1CF22 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF41964 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF43007 (sub_FFF42FFB) [Code_Near_Call]
;   <- 0xFFF43014 (sub_FFF42FFB) [Code_Near_Call]
;   <- 0xFFF43028 (sub_FFF4301D) [Code_Near_Call]
;   <- 0xFFF43034 (sub_FFF4301D) [Code_Near_Call]
;   <- 0xFFF43048 (sub_FFF4303D) [Code_Near_Call]
;   <- 0xFFF4305C (sub_FFF4303D) [Code_Near_Call]
;   <- 0xFFF430A7 (sub_FFF4309C) [Code_Near_Call]
;   <- 0xFFF430B3 (sub_FFF4309C) [Code_Near_Call]
;   <- 0xFFF4D15B (sub_FFF4D153) [Code_Near_Jump]
;   <- 0xFFF54894 (sub_FFF5484A) [Code_Near_Call]
;   <- 0xFFF548EF (sub_FFF5484A) [Code_Near_Call]
;   <- 0xFFF5491C (sub_FFF548F6) [Code_Near_Jump]
;   <- 0xFFF5492E (sub_FFF54920) [Code_Near_Jump]
;   <- 0xFFF54982 (sub_FFF54932) [Code_Near_Call]
; ============================================================================

sub_FFF43139:
  ; XREF IN: 0xFFF09946(Code_Near_Call), 0xFFF0B3E2(Code_Near_Call), 0xFFF1C0D6(Code_Near_Call), 0xFFF1CF22(Code_Near_Call), 0xFFF41964(Code_Near_Call), 0xFFF43007(Code_Near_Call), 0xFFF43014(Code_Near_Call), 0xFFF43028(Code_Near_Call), ... (+11)
  FFF43139  7FB8              clrpsw  i
loc_FFF4313B:
  ; XREF IN: 0xFFF43140(Code_Near_Jump)
  FFF4313B  FD6A05            mvfc    psw, r5
  FFF4313E  7D05              btst    #10h, r5
  FFF43140  21FB              bne.b   loc_FFF4313B  ; XREF OUT: 0xFFF4313B:loc_FFF4313B
  FFF43142  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF43147  F2511202          bset    #1, 212h[r5].b
  FFF4314B  FB5E908108        mov.l   #byte_88190, r5  ; XREF OUT: 0x00088190:byte_88190
  FFF43150  F15004            bset    #0, 4[r5].b
  FFF43153  7FA8              setpsw  i
  FFF43155  02                rts
