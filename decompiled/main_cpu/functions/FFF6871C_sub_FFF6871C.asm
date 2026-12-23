; ============================================================================
; Function: sub_FFF6871C
; Address:  0xFFF6871C - 0xFFF6872F (size=19 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF446C7 (sub_FFF44688) [Code_Near_Call]
;   <- 0xFFF4EA41 (sub_FFF4E93D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF661B5 (sub_FFF661B5) [Code_Near_Jump]
; ============================================================================

sub_FFF6871C:
  ; XREF IN: 0xFFF446C7(Code_Near_Call), 0xFFF4EA41(Code_Near_Call)
  FFF6871C  FB42441C0100      mov.l   #byte_11C44, r4  ; XREF OUT: 0x00011C44:byte_11C44
  FFF68722  5845              movu.b  [r4], r5
  FFF68724  6105              cmp     #0, r5
  FFF68726  10                beq.s   loc_FFF6872E  ; XREF OUT: 0xFFF6872E:loc_FFF6872E
  FFF68727  F84400            mov.b   #0, [r4]
  FFF6872A  048BDAFF          bra.a   sub_FFF661B5  ; XREF OUT: 0xFFF661B5:sub_FFF661B5
loc_FFF6872E:
  ; XREF IN: 0xFFF68726(Code_Near_Jump)
  FFF6872E  02                rts
