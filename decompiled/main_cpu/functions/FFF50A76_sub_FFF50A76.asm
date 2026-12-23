; ============================================================================
; Function: sub_FFF50A76
; Address:  0xFFF50A76 - 0xFFF50A7E (size=54 bytes, chunks=2)
; Callers (4):
;   <- 0xFFF50A82 (sub_FFF50A7E) [Code_Near_Call]
;   <- 0xFFF50AA9 (sub_FFF50AA5) [Code_Near_Call]
;   <- 0xFFF50AD0 (sub_FFF50ACC) [Code_Near_Call]
;   <- 0xFFF50C13 (sub_FFF50BFB) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EEED: '        '
; ============================================================================

; --- Chunk 0xFFF50A76..0xFFF50A7E ---
sub_FFF50A76:
  ; XREF IN: 0xFFF50A82(Code_Near_Call), 0xFFF50AA9(Code_Near_Call), 0xFFF50AD0(Code_Near_Call), 0xFFF50C13(Code_Near_Call)
  FFF50A76  FB12700D0000      mov.l   #byte_D70, r1  ; XREF OUT: 0x00000D70:byte_D70
  FFF50A7C  2ECC              bra.b   loc_FFF50A48  ; XREF OUT: 0xFFF50A48:loc_FFF50A48
; --- Chunk 0xFFF50A48..0xFFF50A76 ---
loc_FFF50A48:
  ; XREF IN: 0xFFF50A7C(Code_Near_Jump)
  FFF50A48  6E67              pushm   r6-r7
  FFF50A4A  EF17              mov.l   r1, r7
  FFF50A4C  FB22EDEEF9FF      mov.l   #asc_FFF9EEED, r2; "        "  ; XREF OUT: 0xFFF9EEED:asc_FFF9EEED
  FFF50A52  711122            add     #22h, r1, r1 ; '"'
  FFF50A55  6683              mov.l   #8, r3
  FFF50A57  05A4AB02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF50A5B  6606              mov.l   #0, r6
  FFF50A5D  6101              cmp     #0, r1
  FFF50A5F  2112              bne.b   loc_FFF50A71  ; XREF OUT: 0xFFF50A71:loc_FFF50A71
  FFF50A61  B275              movu.b  8[r7], r5
  FFF50A63  6865              shlr    #6, r5
  FFF50A65  5B55              movu.b  r5, r5
  FFF50A67  6105              cmp     #0, r5
  FFF50A69  18                bne.s   loc_FFF50A71  ; XREF OUT: 0xFFF50A71:loc_FFF50A71
  FFF50A6A  EC75              mov.l   [r7], r5
  FFF50A6C  6105              cmp     #0, r5
  FFF50A6E  13                beq.s   loc_FFF50A71  ; XREF OUT: 0xFFF50A71:loc_FFF50A71
  FFF50A6F  6616              mov.l   #1, r6
loc_FFF50A71:
  ; XREF IN: 0xFFF50A5F(Code_Near_Jump), 0xFFF50A69(Code_Near_Jump), 0xFFF50A6E(Code_Near_Jump)
  FFF50A71  EF61              mov.l   r6, r1
  FFF50A73  3F6702            rtsd    #8, r6-r7
