; ============================================================================
; Function: sub_FFF34650
; Address:  0xFFF34650 - 0xFFF34660 (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF34650:
  ; XREF IN: 0xFFF7FC60(Data_Offset)
  FFF34650  6603              mov.l   #0, r3
  FFF34652  FB224046F3FF      mov.l   #sub_FFF34640, r2  ; XREF OUT: 0xFFF34640:sub_FFF34640
  FFF34658  EF34              mov.l   r3, r4
  FFF3465A  66A1              mov.l   #0Ah, r1
  FFF3465C  0411C9FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
