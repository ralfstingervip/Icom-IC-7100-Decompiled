; ============================================================================
; Function: sub_FFF005E9
; Address:  0xFFF005E9 - 0xFFF005F5 (size=12 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF009E4 (sub_FFF0097A) [Code_Near_Call]
;   <- 0xFFF00A0B (sub_FFF00A03) [Code_Near_Call]
;   <- 0xFFF00C01 (sub_FFF00BFB) [Code_Near_Call]
; ============================================================================

sub_FFF005E9:
  ; XREF IN: 0xFFF009E4(Code_Near_Call), 0xFFF00A0B(Code_Near_Call), 0xFFF00C01(Code_Near_Call)
  FFF005E9  FB524017F0FF      mov.l   #unk_FFF01740, r5  ; XREF OUT: 0xFFF01740:unk_FFF01740
  FFF005EF  EC55              mov.l   [r5], r5
  FFF005F1  FD6850            mvtc    r5, psw
  FFF005F4  02                rts
