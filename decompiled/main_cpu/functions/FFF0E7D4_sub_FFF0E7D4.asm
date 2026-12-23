; ============================================================================
; Function: sub_FFF0E7D4
; Address:  0xFFF0E7D4 - 0xFFF0E82C (size=88 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0E9F0 (sub_FFF0E9E5) [Code_Near_Call]
;   <- 0xFFF23204 (sub_FFF23204) [Code_Near_Call]
; ============================================================================

sub_FFF0E7D4:
  ; XREF IN: 0xFFF0E9F0(Code_Near_Call), 0xFFF23204(Code_Near_Call)
  FFF0E7D4  FB52298C0000      mov.l   #byte_8C29, r5  ; XREF OUT: 0x00008C29:byte_8C29
  FFF0E7DA  7544B0            mov.l   #-50h, r4
  FFF0E7DD  754320            mov.l   #20h, r3 ; ' '
loc_FFF0E7E0:
  ; XREF IN: 0xFFF0E7E5(Code_Near_Jump)
  FFF0E7E0  FD2053            mov.b   r3, [r5+]
  FFF0E7E3  6014              sub     #1, r4
  FFF0E7E5  21FB              bne.b   loc_FFF0E7E0  ; XREF OUT: 0xFFF0E7E0:loc_FFF0E7E0
  FFF0E7E7  6605              mov.l   #0, r5
  FFF0E7E9  FB420E8D0000      mov.l   #byte_8D0E, r4  ; XREF OUT: 0x00008D0E:byte_8D0E
  FFF0E7EF  C345              mov.b   r5, [r4]
  FFF0E7F1  FB420F8D0000      mov.l   #byte_8D0F, r4  ; XREF OUT: 0x00008D0F:byte_8D0F
  FFF0E7F7  C345              mov.b   r5, [r4]
  FFF0E7F9  FB42DB8C0000      mov.l   #byte_8CDB, r4  ; XREF OUT: 0x00008CDB:byte_8CDB
  FFF0E7FF  C345              mov.b   r5, [r4]
  FFF0E801  FB42DC8C0000      mov.l   #byte_8CDC, r4  ; XREF OUT: 0x00008CDC:byte_8CDC
  FFF0E807  C345              mov.b   r5, [r4]
  FFF0E809  FB42DD8C0000      mov.l   #byte_8CDD, r4  ; XREF OUT: 0x00008CDD:byte_8CDD
  FFF0E80F  C345              mov.b   r5, [r4]
  FFF0E811  FB52DA8C0000      mov.l   #byte_8CDA, r5  ; XREF OUT: 0x00008CDA:byte_8CDA
  FFF0E817  F05E              bclr    #6, [r5].b
  FFF0E819  6605              mov.l   #0, r5
  FFF0E81B  FB42DE8C0000      mov.l   #byte_8CDE, r4  ; XREF OUT: 0x00008CDE:byte_8CDE
  FFF0E821  C345              mov.b   r5, [r4]
  FFF0E823  FB42DF8C0000      mov.l   #byte_8CDF, r4  ; XREF OUT: 0x00008CDF:byte_8CDF
  FFF0E829  C345              mov.b   r5, [r4]
  FFF0E82B  02                rts
