; ============================================================================
; Function: sub_FFF22226
; Address:  0xFFF22226 - 0xFFF2223F (size=25 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF07F1B (sub_FFF07EF7) [Code_Near_Call]
;   <- 0xFFF07F91 (sub_FFF07F4C) [Code_Near_Call]
;   <- 0xFFF07FFB (sub_FFF07FAC) [Code_Near_Call]
;   <- 0xFFF081BA (sub_FFF0818E) [Code_Near_Call]
;   <- 0xFFF1F6DF (sub_FFF1F69A) [Code_Near_Call]
;   <- 0xFFF1F739 (sub_FFF1F737) [Code_Near_Call]
;   <- 0xFFF21F4C (sub_FFF21F1D) [Code_Near_Call]
;   <- 0xFFF2207E (sub_FFF2207E) [Code_Near_Call]
;   <- 0xFFF220CB (sub_FFF220CB) [Code_Near_Call]
;   <- 0xFFF221A3 (sub_FFF221A1) [Code_Near_Call]
;   <- 0xFFF22213 (sub_FFF221E4) [Code_Near_Call]
;   <- 0xFFF23411 (sub_FFF23411) [Code_Near_Call]
;   <- 0xFFF23449 (sub_FFF23449) [Code_Near_Call]
; ============================================================================

sub_FFF22226:
  ; XREF IN: 0xFFF07F1B(Code_Near_Call), 0xFFF07F91(Code_Near_Call), 0xFFF07FFB(Code_Near_Call), 0xFFF081BA(Code_Near_Call), 0xFFF1F6DF(Code_Near_Call), 0xFFF1F739(Code_Near_Call), 0xFFF21F4C(Code_Near_Call), 0xFFF2207E(Code_Near_Call), ... (+5)
  FFF22226  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2222C  B94D              movu.w  0Ah[r4], r5
  FFF2222E  6601              mov.l   #0, r1
  FFF22230  755516            cmp     #16h, r5
  FFF22233  11                beq.s   loc_FFF2223C  ; XREF OUT: 0xFFF2223C:loc_FFF2223C
  FFF22234  755529            cmp     #29h, r5 ; ')'
  FFF22237  15                beq.s   loc_FFF2223C  ; XREF OUT: 0xFFF2223C:loc_FFF2223C
  FFF22238  7555CB            cmp     #-35h, r5
  FFF2223B  1B                bne.s   loc_FFF2223E  ; XREF OUT: 0xFFF2223E:loc_FFF2223E
loc_FFF2223C:
  ; XREF IN: 0xFFF22233(Code_Near_Jump), 0xFFF22237(Code_Near_Jump)
  FFF2223C  6611              mov.l   #1, r1
loc_FFF2223E:
  ; XREF IN: 0xFFF2223B(Code_Near_Jump)
  FFF2223E  02                rts
