; ============================================================================
; Function: sub_FFF00552
; Address:  0xFFF00552 - 0xFFF00578 (size=38 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF35D61 (sub_FFF35D55) [Code_Near_Call]
;   <- 0xFFF430ED (sub_FFF430E1) [Code_Near_Call]
; ============================================================================

sub_FFF00552:
  ; XREF IN: 0xFFF35D61(Code_Near_Call), 0xFFF430ED(Code_Near_Call)
  FFF00552  7EC0              pushc   psw
  FFF00554  FBF24017F0FF      mov.l   #unk_FFF01740, r15  ; XREF OUT: 0xFFF01740:unk_FFF01740
  FFF0055A  ECFF              mov.l   [r15], r15
  FFF0055C  FD68F0            mvtc    r15, psw
  FFF0055F  FBF23CCCF7FF      mov.l   #unk_FFF7CC3C, r15  ; XREF OUT: 0xFFF7CC3C:unk_FFF7CC3C
  FFF00565  EF0E              mov.l   sp, r14
  FFF00567  ECF0              mov.l   [r15], sp
  FFF00569  7EAE              push.l  r14
  FFF0056B  FBF2C20DF0FF      mov.l   #sub_FFF00DC2, r15  ; XREF OUT: 0xFFF00DC2:sub_FFF00DC2
  FFF00571  7F1F              jsr     r15
  FFF00573  7EB0              pop     sp
  FFF00575  7EE0              popc    psw
  FFF00577  02                rts
