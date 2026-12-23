; ============================================================================
; Function: sub_FFF00578
; Address:  0xFFF00578 - 0xFFF0059E (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35CEC (sub_FFF35CEA) [Code_Near_Call]
; ============================================================================

sub_FFF00578:
  ; XREF IN: 0xFFF35CEC(Code_Near_Call)
  FFF00578  7EC0              pushc   psw
  FFF0057A  FBF24017F0FF      mov.l   #unk_FFF01740, r15  ; XREF OUT: 0xFFF01740:unk_FFF01740
  FFF00580  ECFF              mov.l   [r15], r15
  FFF00582  FD68F0            mvtc    r15, psw
  FFF00585  FBF23CCCF7FF      mov.l   #unk_FFF7CC3C, r15  ; XREF OUT: 0xFFF7CC3C:unk_FFF7CC3C
  FFF0058B  EF0E              mov.l   sp, r14
  FFF0058D  ECF0              mov.l   [r15], sp
  FFF0058F  7EAE              push.l  r14
  FFF00591  FBF2CC0DF0FF      mov.l   #sub_FFF00DCC, r15  ; XREF OUT: 0xFFF00DCC:sub_FFF00DCC
  FFF00597  7F1F              jsr     r15
  FFF00599  7EB0              pop     sp
  FFF0059B  7EE0              popc    psw
  FFF0059D  02                rts
