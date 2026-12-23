; ============================================================================
; Function: sub_FFF19861
; Address:  0xFFF19861 - 0xFFF1987A (size=25 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF18E58 (sub_FFF18D60) [Code_Near_Call]
;   <- 0xFFF3D50B (sub_FFF3D4AC) [Code_Near_Call]
;   <- 0xFFF4387C (sub_FFF43863) [Code_Near_Call]
;   <- 0xFFF43974 (sub_FFF4394F) [Code_Near_Call]
;   <- 0xFFF43EA5 (sub_FFF43DFA) [Code_Near_Call]
;   <- 0xFFF44414 (sub_FFF4440A) [Code_Near_Call]
;   <- 0xFFF46B94 (sub_FFF46A7B) [Code_Near_Call]
; ============================================================================

sub_FFF19861:
  ; XREF IN: 0xFFF18E58(Code_Near_Call), 0xFFF3D50B(Code_Near_Call), 0xFFF4387C(Code_Near_Call), 0xFFF43974(Code_Near_Call), 0xFFF43EA5(Code_Near_Call), 0xFFF44414(Code_Near_Call), 0xFFF46B94(Code_Near_Call)
  FFF19861  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF19867  B94D              movu.w  0Ah[r4], r5
  FFF19869  6601              mov.l   #0, r1
  FFF1986B  755536            cmp     #36h, r5 ; '6'
  FFF1986E  11                beq.s   loc_FFF19877  ; XREF OUT: 0xFFF19877:loc_FFF19877
  FFF1986F  755538            cmp     #38h, r5 ; '8'
  FFF19872  15                beq.s   loc_FFF19877  ; XREF OUT: 0xFFF19877:loc_FFF19877
  FFF19873  75553C            cmp     #3Ch, r5 ; '<'
  FFF19876  1B                bne.s   loc_FFF19879  ; XREF OUT: 0xFFF19879:loc_FFF19879
loc_FFF19877:
  ; XREF IN: 0xFFF1986E(Code_Near_Jump), 0xFFF19872(Code_Near_Jump)
  FFF19877  6611              mov.l   #1, r1
loc_FFF19879:
  ; XREF IN: 0xFFF19876(Code_Near_Jump)
  FFF19879  02                rts
