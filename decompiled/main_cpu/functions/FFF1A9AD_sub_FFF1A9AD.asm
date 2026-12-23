; ============================================================================
; Function: sub_FFF1A9AD
; Address:  0xFFF1A9AD - 0xFFF1A9C9 (size=28 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF07348 (sub_FFF07324) [Code_Near_Call]
;   <- 0xFFF07566 (sub_FFF0752D) [Code_Near_Call]
;   <- 0xFFF080A3 (sub_FFF08046) [Code_Near_Call]
;   <- 0xFFF08E6F (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF227BA (sub_FFF22762) [Code_Near_Call]
;   <- 0xFFF2DCD2 (sub_FFF2DC9D) [Code_Near_Call]
;   <- 0xFFF2DD2E (sub_FFF2DCFC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF1A995 (sub_FFF1A995) [Code_Near_Call]
; ============================================================================

sub_FFF1A9AD:
  ; XREF IN: 0xFFF07348(Code_Near_Call), 0xFFF07566(Code_Near_Call), 0xFFF080A3(Code_Near_Call), 0xFFF08E6F(Code_Near_Call), 0xFFF227BA(Code_Near_Call), 0xFFF2DCD2(Code_Near_Call), 0xFFF2DD2E(Code_Near_Call)
  FFF1A9AD  6E67              pushm   r6-r7
  FFF1A9AF  EF16              mov.l   r1, r6
  FFF1A9B1  5811              movu.b  [r1], r1
  FFF1A9B3  39A5FF            bsr.w   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF1A9B6  EF17              mov.l   r1, r7
  FFF1A9B8  716101            add     #1, r6, r1
  FFF1A9BB  741700E1F505      mul     #5F5E100h, r7
  FFF1A9C1  39D4FF            bsr.w   sub_FFF1A995  ; XREF OUT: 0xFFF1A995:sub_FFF1A995
  FFF1A9C4  4B71              add     r7, r1
  FFF1A9C6  3F6702            rtsd    #8, r6-r7
