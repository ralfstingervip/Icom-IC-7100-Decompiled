; ============================================================================
; Function: sub_FFF3EC1D
; Address:  0xFFF3EC1D - 0xFFF3EC46 (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3EC5A (sub_FFF3EC46) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2B06D (sub_FFF2B06D) [Code_Near_Call]
; ============================================================================

sub_FFF3EC1D:
  ; XREF IN: 0xFFF3EC5A(Code_Near_Call)
  FFF3EC1D  7EA6              push.l  r6
  FFF3EC1F  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3EC25  6606              mov.l   #0, r6
  FFF3EC27  F5574A            btst    #7, 4Ah[r5].b
  FFF3EC2A  2117              bne.b   loc_FFF3EC41  ; XREF OUT: 0xFFF3EC41:loc_FFF3EC41
  FFF3EC2C  F5564A            btst    #6, 4Ah[r5].b
  FFF3EC2F  2012              beq.b   loc_FFF3EC41  ; XREF OUT: 0xFFF3EC41:loc_FFF3EC41
  FFF3EC31  F457              btst    #7, [r5].b
  FFF3EC33  210C              bne.b   loc_FFF3EC3F  ; XREF OUT: 0xFFF3EC3F:loc_FFF3EC3F
  FFF3EC35  59514B            movu.b  4Bh[r5], r1
  FFF3EC38  0535C4FE          bsr.a   sub_FFF2B06D  ; XREF OUT: 0xFFF2B06D:sub_FFF2B06D
  FFF3EC3C  6101              cmp     #0, r1
  FFF3EC3E  1B                bne.s   loc_FFF3EC41  ; XREF OUT: 0xFFF3EC41:loc_FFF3EC41
loc_FFF3EC3F:
  ; XREF IN: 0xFFF3EC33(Code_Near_Jump)
  FFF3EC3F  6616              mov.l   #1, r6
loc_FFF3EC41:
  ; XREF IN: 0xFFF3EC2A(Code_Near_Jump), 0xFFF3EC2F(Code_Near_Jump), 0xFFF3EC3E(Code_Near_Jump)
  FFF3EC41  EF61              mov.l   r6, r1
  FFF3EC43  3F6601            rtsd    #4, r6-r6
