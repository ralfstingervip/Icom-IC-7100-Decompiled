; ============================================================================
; Function: sub_FFF6AEFD
; Address:  0xFFF6AEFD - 0xFFF6AF24 (size=39 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF6AEFD:
  ; XREF IN: 0xFFF7FB64(Data_Offset)
  FFF6AEFD  FB42C08A0000      mov.l   #byte_8AC0, r4  ; XREF OUT: 0x00008AC0:byte_8AC0
  FFF6AF03  F84400            mov.b   #0, [r4]
  FFF6AF06  FB42C28A0000      mov.l   #byte_8AC2, r4  ; XREF OUT: 0x00008AC2:byte_8AC2
  FFF6AF0C  F84401            mov.b   #1, [r4]
  FFF6AF0F  FB32F6A9F6FF      mov.l   #sub_FFF6A9F6, r3  ; XREF OUT: 0xFFF6A9F6:sub_FFF6A9F6
  FFF6AF15  FB22DFA9F6FF      mov.l   #sub_FFF6A9DF, r2  ; XREF OUT: 0xFFF6A9DF:sub_FFF6A9DF
  FFF6AF1B  6604              mov.l   #0, r4
  FFF6AF1D  75411A            mov.l   #1Ah, r1
  FFF6AF20  044D60FA          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
