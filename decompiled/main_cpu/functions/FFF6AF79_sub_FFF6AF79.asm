; ============================================================================
; Function: sub_FFF6AF79
; Address:  0xFFF6AF79 - 0xFFF6AFB8 (size=63 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF6AF79:
  ; XREF IN: 0xFFF7FBA0(Data_Offset)
  FFF6AF79  FB322EC40000      mov.l   #byte_C42E, r3  ; XREF OUT: 0x0000C42E:byte_C42E
  FFF6AF7F  5835              movu.b  [r3], r5
  FFF6AF81  FB42C18A0000      mov.l   #byte_8AC1, r4  ; XREF OUT: 0x00008AC1:byte_8AC1
  FFF6AF87  C345              mov.b   r5, [r4]
  FFF6AF89  B03C              movu.b  1[r3], r4
  FFF6AF8B  FB32C28A0000      mov.l   #byte_8AC2, r3  ; XREF OUT: 0x00008AC2:byte_8AC2
  FFF6AF91  C334              mov.b   r4, [r3]
  FFF6AF93  FB42C08A0000      mov.l   #byte_8AC0, r4  ; XREF OUT: 0x00008AC0:byte_8AC0
  FFF6AF99  6105              cmp     #0, r5
  FFF6AF9B  15                beq.s   loc_FFF6AFA0  ; XREF OUT: 0xFFF6AFA0:loc_FFF6AFA0
  FFF6AF9C  F84400            mov.b   #0, [r4]
  FFF6AF9F  0C                bra.s   loc_FFF6AFA3  ; XREF OUT: 0xFFF6AFA3:loc_FFF6AFA3
loc_FFF6AFA0:
  ; XREF IN: 0xFFF6AF9B(Code_Near_Jump)
  FFF6AFA0  F84401            mov.b   #1, [r4]
loc_FFF6AFA3:
  ; XREF IN: 0xFFF6AF9F(Code_Near_Jump)
  FFF6AFA3  FB32F6A9F6FF      mov.l   #sub_FFF6A9F6, r3  ; XREF OUT: 0xFFF6A9F6:sub_FFF6A9F6
  FFF6AFA9  FB22DFA9F6FF      mov.l   #sub_FFF6A9DF, r2  ; XREF OUT: 0xFFF6A9DF:sub_FFF6A9DF
  FFF6AFAF  6604              mov.l   #0, r4
  FFF6AFB1  75411A            mov.l   #1Ah, r1
  FFF6AFB4  04B95FFA          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
