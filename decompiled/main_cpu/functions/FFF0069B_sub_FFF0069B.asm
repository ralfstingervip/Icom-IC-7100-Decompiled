; ============================================================================
; Function: sub_FFF0069B
; Address:  0xFFF0069B - 0xFFF006F9 (size=94 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5FB1C (sub_FFF5FAC8) [Code_Near_Call]
; ============================================================================

sub_FFF0069B:
  ; XREF IN: 0xFFF5FB1C(Code_Near_Call)
  FFF0069B  60C0              sub     #0Ch, sp
  FFF0069D  A00A              mov.l   r2, 0Ch+var_8[sp]
  FFF0069F  E301              mov.l   r1, 0Ch+var_C[sp]
  FFF006A1  C301              mov.b   r1, 0Ch+var_C[sp]
  FFF006A3  9082              mov.w   r2, 0Ch+var_8[sp]
  FFF006A5  FD6A04            mvfc    psw, r4
  FFF006A8  FD6745            revl    r4, r5
  FFF006AB  FB424017F0FF      mov.l   #unk_FFF01740, r4  ; XREF OUT: 0xFFF01740:unk_FFF01740
  FFF006B1  EC44              mov.l   [r4], r4
  FFF006B3  64F5              and     #0Fh, r5
  FFF006B5  6984              shlr    #18h, r4
  FFF006B7  A085              mov.l   r5, 0Ch+var_4[sp]
  FFF006B9  FD6A05            mvfc    psw, r5
  FFF006BC  6DC4              shll    #1Ch, r4
  FFF006BE  FB32FFFFFFF0      mov.l   #-0F000001h, r3
  FFF006C4  6844              shlr    #4, r4
  FFF006C6  5335              and     r3, r5
  FFF006C8  5745              or      r4, r5
  FFF006CA  FD6850            mvtc    r5, psw
  FFF006CD  5804              movu.b  0Ch+var_C[sp], r4
  FFF006CF  6014              sub     #1, r4
  FFF006D1  5B45              movu.b  r4, r5
  FFF006D3  C304              mov.b   r4, 0Ch+var_C[sp]
  FFF006D5  6C15              shll    #1, r5
  FFF006D7  FB4214360100      mov.l   #byte_13614, r4  ; XREF OUT: 0x00013614:byte_13614
  FFF006DD  4B54              add     r5, r4
  FFF006DF  5C45              movu.w  [r4], r5
  FFF006E1  06D10502          and     0Ch+var_8[sp].uw, r5
  FFF006E5  D345              mov.w   r5, [r4]
  FFF006E7  FD6A05            mvfc    psw, r5
  FFF006EA  A882              mov.l   0Ch+var_4[sp], r2
  FFF006EC  5335              and     r3, r5
  FFF006EE  6DC2              shll    #1Ch, r2
  FFF006F0  6842              shlr    #4, r2
  FFF006F2  5725              or      r2, r5
  FFF006F4  FD6850            mvtc    r5, psw
  FFF006F7  6703              rtsd    #3
