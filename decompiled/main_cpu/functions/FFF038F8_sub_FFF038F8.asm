; ============================================================================
; Function: sub_FFF038F8
; Address:  0xFFF038F8 - 0xFFF03915 (size=29 bytes, chunks=1)
; Callers (21):
;   <- 0xFFF032E8 (sub_FFF031E8) [Code_Near_Call]
;   <- 0xFFF03373 (sub_FFF031E8) [Code_Near_Call]
;   <- 0xFFF03821 (sub_FFF037BC) [Code_Near_Call]
;   <- 0xFFF03841 (sub_FFF037BC) [Code_Near_Call]
;   <- 0xFFF03854 (sub_FFF037BC) [Code_Near_Call]
;   <- 0xFFF038B6 (sub_FFF037BC) [Code_Near_Call]
;   <- 0xFFF03DFF (sub_FFF03DED) [Code_Near_Call]
;   <- 0xFFF03EA0 (sub_FFF03E32) [Code_Near_Call]
;   <- 0xFFF03EF4 (sub_FFF03EDD) [Code_Near_Call]
;   <- 0xFFF03F46 (sub_FFF03F0E) [Code_Near_Call]
;   <- 0xFFF03F67 (sub_FFF03F52) [Code_Near_Call]
;   <- 0xFFF03FAE (sub_FFF03F52) [Code_Near_Call]
;   <- 0xFFF04646 (sub_FFF04637) [Code_Near_Call]
;   <- 0xFFF046C1 (sub_FFF046B2) [Code_Near_Call]
;   <- 0xFFF10535 (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF10558 (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF1058A (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF105B7 (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF106FF (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF10731 (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF18972 (sub_FFF1892A) [Code_Near_Call]
; ============================================================================

sub_FFF038F8:
  ; XREF IN: 0xFFF032E8(Code_Near_Call), 0xFFF03373(Code_Near_Call), 0xFFF03821(Code_Near_Call), 0xFFF03841(Code_Near_Call), 0xFFF03854(Code_Near_Call), 0xFFF038B6(Code_Near_Call), 0xFFF03DFF(Code_Near_Call), 0xFFF03EA0(Code_Near_Call), ... (+13)
  FFF038F8  6603              mov.l   #0, r3
  FFF038FA  FB4280D0F7FF      mov.l   #unk_FFF7D080, r4  ; XREF OUT: 0xFFF7D080:unk_FFF7D080
  FFF03900  5F11              movu.w  r1, r1
  FFF03902  09                bra.s   loc_FFF0390B  ; XREF OUT: 0xFFF0390B:loc_FFF0390B
loc_FFF03903:
  ; XREF IN: 0xFFF03910(Code_Near_Jump)
  FFF03903  4715              cmp     r1, r5
  FFF03905  1C                bne.s   loc_FFF03909  ; XREF OUT: 0xFFF03909:loc_FFF03909
  FFF03906  A84B              mov.l   4[r4], r3
  FFF03908  0A                bra.s   loc_FFF03912  ; XREF OUT: 0xFFF03912:loc_FFF03912
loc_FFF03909:
  ; XREF IN: 0xFFF03905(Code_Near_Jump)
  FFF03909  6284              add     #8, r4
loc_FFF0390B:
  ; XREF IN: 0xFFF03902(Code_Near_Jump)
  FFF0390B  5845              movu.b  [r4], r5
  FFF0390D  7555FF            cmp     #-1, r5
  FFF03910  21F3              bne.b   loc_FFF03903  ; XREF OUT: 0xFFF03903:loc_FFF03903
loc_FFF03912:
  ; XREF IN: 0xFFF03908(Code_Near_Jump)
  FFF03912  EF31              mov.l   r3, r1
  FFF03914  02                rts
