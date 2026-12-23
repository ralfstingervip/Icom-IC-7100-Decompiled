; ============================================================================
; Function: sub_FFF716AC
; Address:  0xFFF716AC - 0xFFF7170F (size=99 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF79AFD (sub_FFF79AF7) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF70E8D (sub_FFF70E8D) [Code_Near_Call]
;   -> 0xFFF703B7 (sub_FFF703B7) [Code_Near_Call]
;   -> 0xFFF70EF6 (sub_FFF70EF6) [Code_Near_Call]
;   -> 0xFFF70E79 (sub_FFF70E79) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF716AC:
  ; XREF IN: 0xFFF79AFD(Code_Near_Call)
  FFF716AC  6E67              pushm   r6-r7
  FFF716AE  5B16              movu.b  r1, r6
  FFF716B0  FB328ED3F9FF      mov.l   #unk_FFF9D38E, r3  ; XREF OUT: 0xFFF9D38E:unk_FFF9D38E
  FFF716B6  4436              cmp     [r3], r6
  FFF716B8  2847              bge.b   loc_FFF716FF  ; XREF OUT: 0xFFF716FF:loc_FFF716FF
  FFF716BA  EF61              mov.l   r6, r1
  FFF716BC  05D1F7FF          bsr.a   sub_FFF70E8D  ; XREF OUT: 0xFFF70E8D:sub_FFF70E8D
  FFF716C0  EF61              mov.l   r6, r1
  FFF716C2  05F5ECFF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF716C6  EF61              mov.l   r6, r1
  FFF716C8  052EF8FF          bsr.a   sub_FFF70EF6  ; XREF OUT: 0xFFF70EF6:sub_FFF70EF6
  FFF716CC  711700            add     #0, r1, r7
  FFF716CF  2821              bge.b   loc_FFF716F0  ; XREF OUT: 0xFFF716F0:loc_FFF716F0
  FFF716D1  05A8F7FF          bsr.a   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
  FFF716D5  EF61              mov.l   r6, r1
  FFF716D7  05E0ECFF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF716DB  EF61              mov.l   r6, r1
  FFF716DD  05B0F7FF          bsr.a   sub_FFF70E8D  ; XREF OUT: 0xFFF70E8D:sub_FFF70E8D
  FFF716E1  FB1200A520C0      mov.l   #-3FDF5B00h, r1
  FFF716E7  055EEBFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF716EB  EF71              mov.l   r7, r1
  FFF716ED  3F6702            rtsd    #8, r6-r7
loc_FFF716F0:
  ; XREF IN: 0xFFF716CF(Code_Near_Jump)
  FFF716F0  0589F7FF          bsr.a   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
  FFF716F4  EF61              mov.l   r6, r1
  FFF716F6  05C1ECFF          bsr.a   sub_FFF703B7  ; XREF OUT: 0xFFF703B7:sub_FFF703B7
  FFF716FA  6601              mov.l   #0, r1
  FFF716FC  3F6702            rtsd    #8, r6-r7
loc_FFF716FF:
  ; XREF IN: 0xFFF716B8(Code_Near_Jump)
  FFF716FF  FB12009820C0      mov.l   #-3FDF6800h, r1
  FFF71705  0540EBFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF71709  FB16FF            mov.l   #-1, r1
  FFF7170C  3F6702            rtsd    #8, r6-r7
