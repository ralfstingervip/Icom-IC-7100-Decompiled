; ============================================================================
; Function: sub_FFF6AF24
; Address:  0xFFF6AF24 - 0xFFF6AF4C (size=40 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF6AF24:
  ; XREF IN: 0xFFF7FB70(Data_Offset)
  FFF6AF24  FB42C08A0000      mov.l   #byte_8AC0, r4  ; XREF OUT: 0x00008AC0:byte_8AC0
  FFF6AF2A  F84402            mov.b   #2, [r4]
  FFF6AF2D  6605              mov.l   #0, r5
  FFF6AF2F  FB42C28A0000      mov.l   #byte_8AC2, r4  ; XREF OUT: 0x00008AC2:byte_8AC2
  FFF6AF35  C345              mov.b   r5, [r4]
  FFF6AF37  FB32F6A9F6FF      mov.l   #sub_FFF6A9F6, r3  ; XREF OUT: 0xFFF6A9F6:sub_FFF6A9F6
  FFF6AF3D  FB22DFA9F6FF      mov.l   #sub_FFF6A9DF, r2  ; XREF OUT: 0xFFF6A9DF:sub_FFF6A9DF
  FFF6AF43  EF54              mov.l   r5, r4
  FFF6AF45  75411A            mov.l   #1Ah, r1
  FFF6AF48  042560FA          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
