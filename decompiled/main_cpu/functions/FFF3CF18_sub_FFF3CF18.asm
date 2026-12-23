; ============================================================================
; Function: sub_FFF3CF18
; Address:  0xFFF3CF18 - 0xFFF3CF8C (size=116 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3B037 (sub_FFF3B037) [Code_Near_Call]
;   <- 0xFFF3CEEA (sub_FFF3F511) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3CE7A (sub_FFF3CE7A) [Code_Near_Call]
;   -> 0xFFF1AC8D (sub_FFF1AC8D) [Code_Near_Call]
; ============================================================================

sub_FFF3CF18:
  ; XREF IN: 0xFFF3B037(Code_Near_Call), 0xFFF3CEEA(Code_Near_Call)
  FFF3CF18  6E68              pushm   r6-r8
  FFF3CF1A  FB82A8360000      mov.l   #byte_36A8, r8  ; XREF OUT: 0x000036A8:byte_36A8
  FFF3CF20  598104            movu.b  4[r8], r1
  FFF3CF23  FB624ECAF9FF      mov.l   #unk_FFF9CA4E, r6  ; XREF OUT: 0xFFF9CA4E:unk_FFF9CA4E
  FFF3CF29  FB4268C40000      mov.l   #byte_C468, r4  ; XREF OUT: 0x0000C468:byte_C468
  FFF3CF2F  FDC215            shll    #2, r1, r5
  FFF3CF32  FEC162            movu.b  [r1, r6], r2
  FFF3CF35  4B54              add     r5, r4
  FFF3CF37  FB5225D90000      mov.l   #byte_D925, r5  ; XREF OUT: 0x0000D925:byte_D925
  FFF3CF3D  C352              mov.b   r2, [r5]
  FFF3CF3F  661F              mov.l   #1, r15
  FFF3CF41  FB5226D90000      mov.l   #byte_D926, r5  ; XREF OUT: 0x0000D926:byte_D926
  FFF3CF47  C35F              mov.b   r15, [r5]
  FFF3CF49  5C45              movu.w  [r4], r5
  FFF3CF4B  B84B              movu.w  2[r4], r3
  FFF3CF4D  5B55              movu.b  r5, r5
  FFF3CF4F  EF21              mov.l   r2, r1
  FFF3CF51  FB7224D90000      mov.l   #byte_D924, r7  ; XREF OUT: 0x0000D924:byte_D924
  FFF3CF57  FC1751            min     r5, r1
  FFF3CF5A  FB5223D90000      mov.l   #byte_D923, r5  ; XREF OUT: 0x0000D923:byte_D923
  FFF3CF60  C373              mov.b   r3, [r7]
  FFF3CF62  C351              mov.b   r1, [r5]
  FFF3CF64  6040              sub     #4, sp
  FFF3CF66  F80400            mov.b   #0, 4+var_4[sp]
  FFF3CF69  5B33              movu.b  r3, r3
  FFF3CF6B  EFF4              mov.l   r15, r4
  FFF3CF6D  5B11              movu.b  r1, r1
  FFF3CF6F  390BFF            bsr.w   sub_FFF3CE7A  ; XREF OUT: 0xFFF3CE7A:sub_FFF3CE7A
  FFF3CF72  6240              add     #4, sp
  FFF3CF74  C371              mov.b   r1, [r7]
  FFF3CF76  598104            movu.b  4[r8], r1
  FFF3CF79  EF63              mov.l   r6, r3
  FFF3CF7B  6602              mov.l   #0, r2
  FFF3CF7D  0510DDFD          bsr.a   sub_FFF1AC8D  ; XREF OUT: 0xFFF1AC8D:sub_FFF1AC8D
  FFF3CF81  FB5227D90000      mov.l   #byte_D927, r5  ; XREF OUT: 0x0000D927:byte_D927
  FFF3CF87  C351              mov.b   r1, [r5]
  FFF3CF89  3F6803            rtsd    #0Ch, r6-r8
