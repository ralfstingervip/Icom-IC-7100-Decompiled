; ============================================================================
; Function: sub_FFF6F42F
; Address:  0xFFF6F42F - 0xFFF6F46E (size=63 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F473 (sub_FFF6F470) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF4A613 (sub_FFF4A613) [Code_Near_Call]
;   -> 0xFFF4A61D (sub_FFF4A61D) [Code_Near_Call]
;   -> 0xFFF4A626 (sub_FFF4A626) [Code_Near_Call]
;   -> 0xFFF4A62D (sub_FFF4A62D) [Code_Near_Call]
;   -> 0xFFF4A634 (sub_FFF4A634) [Code_Near_Call]
; ============================================================================

sub_FFF6F42F:
  ; XREF IN: 0xFFF6F473(Code_Near_Call)
  FFF6F42F  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF6F435  B145              movu.b  4[r4], r5
  FFF6F437  64F5              and     #0Fh, r5
  FFF6F439  6185              cmp     #8, r5
  FFF6F43B  2132              bne.b   loc_FFF6F46D  ; XREF OUT: 0xFFF6F46D:loc_FFF6F46D
  FFF6F43D  05D6B1FD          bsr.a   sub_FFF4A613  ; XREF OUT: 0xFFF4A613:sub_FFF4A613
  FFF6F441  05DCB1FD          bsr.a   sub_FFF4A61D  ; XREF OUT: 0xFFF4A61D:sub_FFF4A61D
  FFF6F445  6101              cmp     #0, r1
  FFF6F447  2026              beq.b   loc_FFF6F46D  ; XREF OUT: 0xFFF6F46D:loc_FFF6F46D
  FFF6F449  05DDB1FD          bsr.a   sub_FFF4A626  ; XREF OUT: 0xFFF4A626:sub_FFF4A626
  FFF6F44D  FB42D4270000      mov.l   #byte_27D4, r4  ; XREF OUT: 0x000027D4:byte_27D4
  FFF6F453  E014              mov.l   [r1], [r4]
  FFF6F455  05D8B1FD          bsr.a   sub_FFF4A62D  ; XREF OUT: 0xFFF4A62D:sub_FFF4A62D
  FFF6F459  FB42D8270000      mov.l   #byte_27D8, r4  ; XREF OUT: 0x000027D8:byte_27D8
  FFF6F45F  E014              mov.l   [r1], [r4]
  FFF6F461  05D3B1FD          bsr.a   sub_FFF4A634  ; XREF OUT: 0xFFF4A634:sub_FFF4A634
  FFF6F465  FB52A0270000      mov.l   #byte_27A0, r5  ; XREF OUT: 0x000027A0:byte_27A0
  FFF6F46B  A3D9              mov.l   r1, 3Ch[r5]
loc_FFF6F46D:
  ; XREF IN: 0xFFF6F43B(Code_Near_Jump), 0xFFF6F447(Code_Near_Jump)
  FFF6F46D  02                rts
