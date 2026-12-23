; ============================================================================
; Function: sub_FFF3EB45
; Address:  0xFFF3EB45 - 0xFFF3EB83 (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3EBFB (sub_FFF3EBF0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3EADF (sub_FFF3EADF) [Code_Near_Jump]
; ============================================================================

sub_FFF3EB45:
  ; XREF IN: 0xFFF3EBFB(Code_Near_Call)
  FFF3EB45  FB42AED50000      mov.l   #byte_D5AE, r4  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF3EB4B  5845              movu.b  [r4], r5
  FFF3EB4D  6105              cmp     #0, r5
  FFF3EB4F  2112              bne.b   loc_FFF3EB61  ; XREF OUT: 0xFFF3EB61:loc_FFF3EB61
  FFF3EB51  FB12BFD30000      mov.l   #byte_D3BF, r1  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3EB57  711224            add     #24h, r1, r2 ; '$'
  FFF3EB5A  754324            mov.l   #24h, r3 ; '$'
  FFF3EB5D  7F8F              smovf
  FFF3EB5F  2E10              bra.b   loc_FFF3EB6F  ; XREF OUT: 0xFFF3EB6F:loc_FFF3EB6F
loc_FFF3EB61:
  ; XREF IN: 0xFFF3EB4F(Code_Near_Jump)
  FFF3EB61  FB22BFD30000      mov.l   #byte_D3BF, r2  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3EB67  712124            add     #24h, r2, r1 ; '$'
  FFF3EB6A  754324            mov.l   #24h, r3 ; '$'
  FFF3EB6D  7F8F              smovf
loc_FFF3EB6F:
  ; XREF IN: 0xFFF3EB5F(Code_Near_Jump)
  FFF3EB6F  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3EB75  F5574A            btst    #7, 4Ah[r5].b
  FFF3EB78  1A                bne.s   loc_FFF3EB82  ; XREF OUT: 0xFFF3EB82:loc_FFF3EB82
  FFF3EB79  F5564A            btst    #6, 4Ah[r5].b
  FFF3EB7C  1E                bne.s   loc_FFF3EB82  ; XREF OUT: 0xFFF3EB82:loc_FFF3EB82
  FFF3EB7D  6611              mov.l   #1, r1
  FFF3EB7F  3860FF            bra.w   sub_FFF3EADF  ; XREF OUT: 0xFFF3EADF:sub_FFF3EADF
loc_FFF3EB82:
  ; XREF IN: 0xFFF3EB78(Code_Near_Jump), 0xFFF3EB7C(Code_Near_Jump)
  FFF3EB82  02                rts
