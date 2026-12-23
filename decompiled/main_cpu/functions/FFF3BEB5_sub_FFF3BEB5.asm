; ============================================================================
; Function: sub_FFF3BEB5
; Address:  0xFFF3BEB5 - 0xFFF3BEEE (size=57 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF368EE (sub_FFF368DF) [Code_Near_Call]
;   <- 0xFFF3A274 (sub_FFF3A24B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3C35B (sub_FFF3C35B) [Code_Near_Call]
; ============================================================================

sub_FFF3BEB5:
  ; XREF IN: 0xFFF368EE(Code_Near_Call), 0xFFF3A274(Code_Near_Call)
  FFF3BEB5  7EA6              push.l  r6
  FFF3BEB7  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3BEBD  B94D              movu.w  0Ah[r4], r5
  FFF3BEBF  6606              mov.l   #0, r6
  FFF3BEC1  755590            cmp     #-70h, r5
  FFF3BEC4  2023              beq.b   loc_FFF3BEE7  ; XREF OUT: 0xFFF3BEE7:loc_FFF3BEE7
  FFF3BEC6  75558F            cmp     #-71h, r5
  FFF3BEC9  201E              beq.b   loc_FFF3BEE7  ; XREF OUT: 0xFFF3BEE7:loc_FFF3BEE7
  FFF3BECB  754169            mov.l   #69h, r1 ; 'i'
  FFF3BECE  398D04            bsr.w   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF3BED1  6101              cmp     #0, r1
  FFF3BED3  2114              bne.b   loc_FFF3BEE7  ; XREF OUT: 0xFFF3BEE7:loc_FFF3BEE7
  FFF3BED5  754183            mov.l   #-7Dh, r1
  FFF3BED8  398304            bsr.w   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF3BEDB  6101              cmp     #0, r1
  FFF3BEDD  1A                bne.s   loc_FFF3BEE7  ; XREF OUT: 0xFFF3BEE7:loc_FFF3BEE7
  FFF3BEDE  754143            mov.l   #43h, r1 ; 'C'
  FFF3BEE1  397A04            bsr.w   sub_FFF3C35B  ; XREF OUT: 0xFFF3C35B:sub_FFF3C35B
  FFF3BEE4  6101              cmp     #0, r1
  FFF3BEE6  13                beq.s   loc_FFF3BEE9  ; XREF OUT: 0xFFF3BEE9:loc_FFF3BEE9
loc_FFF3BEE7:
  ; XREF IN: 0xFFF3BEC4(Code_Near_Jump), 0xFFF3BEC9(Code_Near_Jump), 0xFFF3BED3(Code_Near_Jump), 0xFFF3BEDD(Code_Near_Jump)
  FFF3BEE7  6616              mov.l   #1, r6
loc_FFF3BEE9:
  ; XREF IN: 0xFFF3BEE6(Code_Near_Jump)
  FFF3BEE9  EF61              mov.l   r6, r1
  FFF3BEEB  3F6601            rtsd    #4, r6-r6
