; ============================================================================
; Function: sub_FFF3EB0E
; Address:  0xFFF3EB0E - 0xFFF3EB45 (size=55 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2AC86 (sub_FFF2AC55) [Code_Near_Call]
;   <- 0xFFF3EBAA (sub_FFF3EB9F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1ABDB (sub_FFF1ABDB) [Code_Near_Call]
;   -> 0xFFF3EADF (sub_FFF3EADF) [Code_Near_Jump]
; ============================================================================

sub_FFF3EB0E:
  ; XREF IN: 0xFFF2AC86(Code_Near_Call), 0xFFF3EBAA(Code_Near_Call)
  FFF3EB0E  FB12BFD30000      mov.l   #byte_D3BF, r1  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3EB14  711224            add     #24h, r1, r2 ; '$'
  FFF3EB17  754324            mov.l   #24h, r3 ; '$'
  FFF3EB1A  05C1C0FD          bsr.a   sub_FFF1ABDB  ; XREF OUT: 0xFFF1ABDB:sub_FFF1ABDB
  FFF3EB1E  FB12A3BD0000      mov.l   #byte_BDA3, r1  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF3EB24  71120C            add     #0Ch, r1, r2
  FFF3EB27  66C3              mov.l   #0Ch, r3
  FFF3EB29  05B2C0FD          bsr.a   sub_FFF1ABDB  ; XREF OUT: 0xFFF1ABDB:sub_FFF1ABDB
  FFF3EB2D  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3EB33  F5574A            btst    #7, 4Ah[r5].b
  FFF3EB36  210E              bne.b   loc_FFF3EB44  ; XREF OUT: 0xFFF3EB44:loc_FFF3EB44
  FFF3EB38  F5564A            btst    #6, 4Ah[r5].b
  FFF3EB3B  19                bne.s   loc_FFF3EB44  ; XREF OUT: 0xFFF3EB44:loc_FFF3EB44
  FFF3EB3C  FCF55F4A          bnot    #5, 4Ah[r5].b
  FFF3EB40  6611              mov.l   #1, r1
  FFF3EB42  2E9D              bra.b   sub_FFF3EADF  ; XREF OUT: 0xFFF3EADF:sub_FFF3EADF
loc_FFF3EB44:
  ; XREF IN: 0xFFF3EB36(Code_Near_Jump), 0xFFF3EB3B(Code_Near_Jump)
  FFF3EB44  02                rts
