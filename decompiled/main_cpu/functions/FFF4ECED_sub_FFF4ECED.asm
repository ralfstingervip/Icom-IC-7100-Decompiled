; ============================================================================
; Function: sub_FFF4ECED
; Address:  0xFFF4ECED - 0xFFF4ED2A (size=73 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF4ECBF (sub_FFF4EBC0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4DCFA (sub_FFF4DCFA) [Code_Near_Call]
;   -> 0xFFF44E04 (sub_FFF44E04) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF4ECED..0xFFF4ED2A ---
sub_FFF4ECED:
  ; XREF IN: 0xFFF4ECBF(Code_Near_Call)
  FFF4ECED  7EA6              push.l  r6
  FFF4ECEF  FB52E0E90000      mov.l   #byte_E9E0, r5  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF4ECF5  6606              mov.l   #0, r6
  FFF4ECF7  F457              btst    #7, [r5].b
  FFF4ECF9  2023              beq.b   loc_FFF4ED1C  ; XREF OUT: 0xFFF4ED1C:loc_FFF4ED1C
  FFF4ECFB  05FFEFFF          bsr.a   sub_FFF4DCFA  ; XREF OUT: 0xFFF4DCFA:sub_FFF4DCFA
  FFF4ECFF  6101              cmp     #0, r1
  FFF4ED01  211B              bne.b   loc_FFF4ED1C  ; XREF OUT: 0xFFF4ED1C:loc_FFF4ED1C
  FFF4ED03  FB42B3D50000      mov.l   #byte_D5B3, r4  ; XREF OUT: 0x0000D5B3:byte_D5B3
  FFF4ED09  5845              movu.b  [r4], r5
  FFF4ED0B  6105              cmp     #0, r5
  FFF4ED0D  210D              bne.b   loc_FFF4ED1A  ; XREF OUT: 0xFFF4ED1A:loc_FFF4ED1A
  FFF4ED0F  FB42B2D50000      mov.l   #byte_D5B2, r4  ; XREF OUT: 0x0000D5B2:byte_D5B2
  FFF4ED15  5845              movu.b  [r4], r5
  FFF4ED17  6105              cmp     #0, r5
  FFF4ED19  13                beq.s   loc_FFF4ED1C  ; XREF OUT: 0xFFF4ED1C:loc_FFF4ED1C
loc_FFF4ED1A:
  ; XREF IN: 0xFFF4ED0D(Code_Near_Jump)
  FFF4ED1A  6616              mov.l   #1, r6
loc_FFF4ED1C:
  ; XREF IN: 0xFFF4ECF9(Code_Near_Jump), 0xFFF4ED01(Code_Near_Jump), 0xFFF4ED19(Code_Near_Jump)
  FFF4ED1C  EF61              mov.l   r6, r1
  FFF4ED1E  05E660FF          bsr.a   sub_FFF44E04  ; XREF OUT: 0xFFF44E04:sub_FFF44E04
  FFF4ED22  EF61              mov.l   r6, r1
  FFF4ED24  7EB6              pop     r6
  FFF4ED26  043158FF          bra.a   loc_FFF44557  ; XREF OUT: 0xFFF44557:loc_FFF44557
; --- Chunk 0xFFF44557..0xFFF44563 ---
loc_FFF44557:
  ; XREF IN: 0xFFF4ED26(Code_Near_Jump)
  FFF44557  FB5284DB0000      mov.l   #byte_DB84, r5  ; XREF OUT: 0x0000DB84:byte_DB84
  FFF4455D  7C01              btst    #0, r1
  FFF4455F  FCFC52            bmgeu   #7, [r5].b
  FFF44562  02                rts
