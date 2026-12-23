; ============================================================================
; Function: sub_FFF42CEB
; Address:  0xFFF42CEB - 0xFFF42CFE (size=47 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF42CCD (sub_FFF42CCD) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF42CFE (sub_FFF42CFE) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF42CEB..0xFFF42CFE ---
sub_FFF42CEB:
  ; XREF IN: 0xFFF42CCD(Code_Near_Jump)
  FFF42CEB  FB22D5DA0000      mov.l   #byte_DAD5, r2  ; XREF OUT: 0x0000DAD5:byte_DAD5
  FFF42CF1  5823              movu.b  [r2], r3
  FFF42CF3  FBF2D4DA0000      mov.l   #byte_DAD4, r15  ; XREF OUT: 0x0000DAD4:byte_DAD4
  FFF42CF9  44F3              cmp     [r15], r3
  FFF42CFB  21D4              bne.b   loc_FFF42CCF  ; XREF OUT: 0xFFF42CCF:loc_FFF42CCF
loc_FFF42CFD:
  ; XREF IN: 0xFFF42CD7(Code_Near_Jump)
  FFF42CFD  02                rts
; --- Chunk 0xFFF42CCF..0xFFF42CEB ---
loc_FFF42CCF:
  ; XREF IN: 0xFFF42CFB(Code_Near_Jump)
  FFF42CCF  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF42CD5  F452              btst    #2, [r5].b
  FFF42CD7  2126              bne.b   loc_FFF42CFD  ; XREF OUT: 0xFFF42CFD:loc_FFF42CFD
  FFF42CD9  EF35              mov.l   r3, r5
  FFF42CDB  FB4298DA0000      mov.l   #byte_DA98, r4  ; XREF OUT: 0x0000DA98:byte_DA98
  FFF42CE1  6213              add     #1, r3
  FFF42CE3  FEC541            movu.b  [r5, r4], r1
  FFF42CE6  C323              mov.b   r3, [r2]
  FFF42CE8  391600            bsr.w   sub_FFF42CFE  ; XREF OUT: 0xFFF42CFE:sub_FFF42CFE
