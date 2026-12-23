; ============================================================================
; Function: sub_FFF51988
; Address:  0xFFF51988 - 0xFFF519D5 (size=77 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF3B542 (sub_FFF3B52D) [Code_Near_Call]
;   <- 0xFFF3B736 (sub_FFF3B71C) [Code_Near_Call]
;   <- 0xFFF3B7EB (sub_FFF3B7D1) [Code_Near_Call]
;   <- 0xFFF3B8D8 (sub_FFF3B8C3) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4D0F5 (sub_FFF4D0F5) [Code_Near_Call]
;   -> 0xFFF4D22C (sub_FFF4D22C) [Code_Near_Call]
; ============================================================================

sub_FFF51988:
  ; XREF IN: 0xFFF3B542(Code_Near_Call), 0xFFF3B736(Code_Near_Call), 0xFFF3B7EB(Code_Near_Call), 0xFFF3B8D8(Code_Near_Call)
  FFF51988  6E67              pushm   r6-r7
  FFF5198A  EF17              mov.l   r1, r7
  FFF5198C  6606              mov.l   #0, r6
loc_FFF5198E:
  ; XREF IN: 0xFFF519C7(Code_Near_Jump)
  FFF5198E  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51994  5945EC            movu.b  0ECh[r4], r5
  FFF51997  6115              cmp     #1, r5
  FFF51999  2113              bne.b   loc_FFF519AC  ; XREF OUT: 0xFFF519AC:loc_FFF519AC
  FFF5199B  6602              mov.l   #0, r2
  FFF5199D  5B71              movu.b  r7, r1
  FFF5199F  0556B7FF          bsr.a   sub_FFF4D0F5  ; XREF OUT: 0xFFF4D0F5:sub_FFF4D0F5
  FFF519A3  7701FFFF00        cmp     #0FFFFh, r1
  FFF519A8  2117              bne.b   loc_FFF519BF  ; XREF OUT: 0xFFF519BF:loc_FFF519BF
  FFF519AA  2E17              bra.b   loc_FFF519C1  ; XREF OUT: 0xFFF519C1:loc_FFF519C1
loc_FFF519AC:
  ; XREF IN: 0xFFF51999(Code_Near_Jump)
  FFF519AC  6125              cmp     #2, r5
  FFF519AE  15                beq.s   loc_FFF519B3  ; XREF OUT: 0xFFF519B3:loc_FFF519B3
  FFF519AF  6135              cmp     #3, r5
  FFF519B1  210E              bne.b   loc_FFF519BF  ; XREF OUT: 0xFFF519BF:loc_FFF519BF
loc_FFF519B3:
  ; XREF IN: 0xFFF519AE(Code_Near_Jump)
  FFF519B3  5B71              movu.b  r7, r1
  FFF519B5  0577B8FF          bsr.a   sub_FFF4D22C  ; XREF OUT: 0xFFF4D22C:sub_FFF4D22C
  FFF519B9  7701FFFF00        cmp     #0FFFFh, r1
  FFF519BE  13                beq.s   loc_FFF519C1  ; XREF OUT: 0xFFF519C1:loc_FFF519C1
loc_FFF519BF:
  ; XREF IN: 0xFFF519A8(Code_Near_Jump), 0xFFF519B1(Code_Near_Jump)
  FFF519BF  6216              add     #1, r6
loc_FFF519C1:
  ; XREF IN: 0xFFF519AA(Code_Near_Jump), 0xFFF519BE(Code_Near_Jump)
  FFF519C1  5B75              movu.b  r7, r5
  FFF519C3  6017              sub     #1, r7
  FFF519C5  6105              cmp     #0, r5
  FFF519C7  21C7              bne.b   loc_FFF5198E  ; XREF OUT: 0xFFF5198E:loc_FFF5198E
  FFF519C9  5B66              movu.b  r6, r6
  FFF519CB  6106              cmp     #0, r6
  FFF519CD  13                beq.s   loc_FFF519D0  ; XREF OUT: 0xFFF519D0:loc_FFF519D0
  FFF519CE  6016              sub     #1, r6
loc_FFF519D0:
  ; XREF IN: 0xFFF519CD(Code_Near_Jump)
  FFF519D0  5B61              movu.b  r6, r1
  FFF519D2  3F6702            rtsd    #8, r6-r7
