; ============================================================================
; Function: sub_FFF2C9AD
; Address:  0xFFF2C9AD - 0xFFF2C9ED (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38D3B (sub_FFF38D31) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4B21E (sub_FFF4B21E) [Code_Near_Call]
;   -> 0xFFF4B230 (sub_FFF4B230) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF2C9AD:
  ; XREF IN: 0xFFF38D3B(Code_Near_Call)
  FFF2C9AD  6E67              pushm   r6-r7
  FFF2C9AF  FB3252B10000      mov.l   #byte_B152, r3  ; XREF OUT: 0x0000B152:byte_B152
  FFF2C9B5  5834              movu.b  [r3], r4
  FFF2C9B7  5B16              movu.b  r1, r6
  FFF2C9B9  7245AC00          add     #0ACh, r4, r5
  FFF2C9BD  FB421E340000      mov.l   #byte_341E, r4  ; XREF OUT: 0x0000341E:byte_341E
  FFF2C9C3  FB7254B10000      mov.l   #byte_B154, r7  ; XREF OUT: 0x0000B154:byte_B154
  FFF2C9C9  D345              mov.w   r5, [r4]
  FFF2C9CB  803E              mov.b   r6, 1[r3]
  FFF2C9CD  EF71              mov.l   r7, r1
  FFF2C9CF  054FE801          bsr.a   sub_FFF4B21E  ; XREF OUT: 0xFFF4B21E:sub_FFF4B21E
  FFF2C9D3  4716              cmp     r1, r6
  FFF2C9D5  200C              beq.b   loc_FFF2C9E1  ; XREF OUT: 0xFFF2C9E1:loc_FFF2C9E1
  FFF2C9D7  717102            add     #2, r7, r1
  FFF2C9DA  EF62              mov.l   r6, r2
  FFF2C9DC  0554E801          bsr.a   sub_FFF4B230  ; XREF OUT: 0xFFF4B230:sub_FFF4B230
  FFF2C9E0  0C                bra.s   loc_FFF2C9E4  ; XREF OUT: 0xFFF2C9E4:loc_FFF2C9E4
loc_FFF2C9E1:
  ; XREF IN: 0xFFF2C9D5(Code_Near_Jump)
  FFF2C9E1  D47701            mov.w   [r7], 2[r7]
loc_FFF2C9E4:
  ; XREF IN: 0xFFF2C9E0(Code_Near_Jump)
  FFF2C9E4  754126            mov.l   #26h, r1 ; '&'
  FFF2C9E7  6F67              popm    r6-r7
  FFF2C9E9  0404F700          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
