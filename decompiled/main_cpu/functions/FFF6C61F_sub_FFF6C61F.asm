; ============================================================================
; Function: sub_FFF6C61F
; Address:  0xFFF6C61F - 0xFFF6C663 (size=68 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6E880 (sub_FFF6E71A) [Code_Near_Call]
;   <- 0xFFF6E9B9 (sub_FFF6E90C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6BFB8 (sub_FFF6BFB8) [Code_Near_Call]
; ============================================================================

sub_FFF6C61F:
  ; XREF IN: 0xFFF6E880(Code_Near_Call), 0xFFF6E9B9(Code_Near_Call)
  FFF6C61F  6E6A              pushm   r6-r10
  FFF6C621  6607              mov.l   #0, r7
  FFF6C623  EF78              mov.l   r7, r8
  FFF6C625  EF16              mov.l   r1, r6
  FFF6C627  EF29              mov.l   r2, r9
  FFF6C629  FBA2D07CF8FF      mov.l   #byte_FFF87CD0, r10; BE32 data -> 0xFFF9F499  ; XREF OUT: 0xFFF87CD0:byte_FFF87CD0
loc_FFF6C62F:
  ; XREF IN: 0xFFF6C645(Code_Near_Jump)
  FFF6C62F  EF61              mov.l   r6, r1
  FFF6C631  EF82              mov.l   r8, r2
  FFF6C633  EFA3              mov.l   r10, r3
  FFF6C635  3983F9            bsr.w   sub_FFF6BFB8  ; XREF OUT: 0xFFF6BFB8:sub_FFF6BFB8
  FFF6C638  4B16              add     r1, r6
  FFF6C63A  4B17              add     r1, r7
  FFF6C63C  6218              add     #1, r8
  FFF6C63E  FD2069            mov.b   r9, [r6+]
  FFF6C641  6217              add     #1, r7
  FFF6C643  61E8              cmp     #0Eh, r8
  FFF6C645  29EA              blt.b   loc_FFF6C62F  ; XREF OUT: 0xFFF6C62F:loc_FFF6C62F
  FFF6C647  EFA3              mov.l   r10, r3
  FFF6C649  66E2              mov.l   #0Eh, r2
  FFF6C64B  EF61              mov.l   r6, r1
  FFF6C64D  396BF9            bsr.w   sub_FFF6BFB8  ; XREF OUT: 0xFFF6BFB8:sub_FFF6BFB8
  FFF6C650  4B17              add     r1, r7
  FFF6C652  6227              add     #2, r7
  FFF6C654  4B16              add     r1, r6
  FFF6C656  FB42C3F2F9FF      mov.l   #asc_FFF9F2C3, r4; "\r\n"  ; XREF OUT: 0xFFF9F2C3:asc_FFF9F2C3
  FFF6C65C  5B71              movu.b  r7, r1
  FFF6C65E  D046              mov.w   [r4], [r6]
  FFF6C660  3F6A05            rtsd    #14h, r6-r10
