; ============================================================================
; Function: sub_FFF4311E
; Address:  0xFFF4311E - 0xFFF43139 (size=27 bytes, chunks=1)
; Callers (19):
;   <- 0xFFF0992A (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0B341 (sub_FFF0B2CD) [Code_Near_Call]
;   <- 0xFFF1CF2A (sub_FFF1CD23) [Code_Near_Jump]
;   <- 0xFFF4128F (sub_FFF411F8) [Code_Near_Call]
;   <- 0xFFF412DB (sub_FFF411F8) [Code_Near_Call]
;   <- 0xFFF43001 (sub_FFF42FFB) [Code_Near_Call]
;   <- 0xFFF4300E (sub_FFF42FFB) [Code_Near_Call]
;   <- 0xFFF43023 (sub_FFF4301D) [Code_Near_Call]
;   <- 0xFFF4302F (sub_FFF4301D) [Code_Near_Call]
;   <- 0xFFF43043 (sub_FFF4303D) [Code_Near_Call]
;   <- 0xFFF43057 (sub_FFF4303D) [Code_Near_Call]
;   <- 0xFFF430A2 (sub_FFF4309C) [Code_Near_Call]
;   <- 0xFFF430AE (sub_FFF4309C) [Code_Near_Call]
;   <- 0xFFF4D153 (sub_FFF4D153) [Code_Near_Call]
;   <- 0xFFF54851 (sub_FFF5484A) [Code_Near_Call]
;   <- 0xFFF548D4 (sub_FFF5484A) [Code_Near_Call]
;   <- 0xFFF548FC (sub_FFF548F6) [Code_Near_Call]
;   <- 0xFFF54920 (sub_FFF54920) [Code_Near_Call]
;   <- 0xFFF54938 (sub_FFF54932) [Code_Near_Call]
; ============================================================================

sub_FFF4311E:
  ; XREF IN: 0xFFF0992A(Code_Near_Call), 0xFFF0B341(Code_Near_Call), 0xFFF1CF2A(Code_Near_Jump), 0xFFF4128F(Code_Near_Call), 0xFFF412DB(Code_Near_Call), 0xFFF43001(Code_Near_Call), 0xFFF4300E(Code_Near_Call), 0xFFF43023(Code_Near_Call), ... (+11)
  FFF4311E  7FB8              clrpsw  i
loc_FFF43120:
  ; XREF IN: 0xFFF43125(Code_Near_Jump)
  FFF43120  FD6A05            mvfc    psw, r5
  FFF43123  7D05              btst    #10h, r5
  FFF43125  21FB              bne.b   loc_FFF43120  ; XREF OUT: 0xFFF43120:loc_FFF43120
  FFF43127  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF4312C  F2491202          bclr    #1, 212h[r4].b
loc_FFF43130:
  ; XREF IN: 0xFFF43134(Code_Near_Jump)
  FFF43130  F6411202          btst    #1, 212h[r4].b
  FFF43134  21FC              bne.b   loc_FFF43130  ; XREF OUT: 0xFFF43130:loc_FFF43130
  FFF43136  7FA8              setpsw  i
  FFF43138  02                rts
