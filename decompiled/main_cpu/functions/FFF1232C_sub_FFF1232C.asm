; ============================================================================
; Function: sub_FFF1232C
; Address:  0xFFF1232C - 0xFFF1236F (size=67 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF119CD (sub_FFF110E6) [Code_Near_Call]
;   <- 0xFFF11E04 (sub_FFF11D3E) [Code_Near_Call]
; ============================================================================

sub_FFF1232C:
  ; XREF IN: 0xFFF119CD(Code_Near_Call), 0xFFF11E04(Code_Near_Call)
  FFF1232C  FB32748D0000      mov.l   #byte_8D74, r3  ; XREF OUT: 0x00008D74:byte_8D74
  FFF12332  B03D              movu.b  1[r3], r5
  FFF12334  B0B4              movu.b  2[r3], r4
  FFF12336  EF31              mov.l   r3, r1
  FFF12338  4745              cmp     r4, r5
  FFF1233A  2821              bge.b   loc_FFF1235B  ; XREF OUT: 0xFFF1235B:loc_FFF1235B
  FFF1233C  FB3243DA0000      mov.l   #byte_DA43, r3  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF12342  B4BC              movu.b  13h[r3], r4
  FFF12344  451403            cmp     3[r1], r4
  FFF12347  2B27              ble.b   loc_FFF1236E  ; XREF OUT: 0xFFF1236E:loc_FFF1236E
  FFF12349  B01D              movu.b  1[r1], r5
  FFF1234B  3CB300            mov.b   #0, 13h[r3]
  FFF1234E  6215              add     #1, r5
  FFF12350  801D              mov.b   r5, 1[r1]
  FFF12352  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF12358  F054              bset    #4, [r5].b
  FFF1235A  02                rts
loc_FFF1235B:
  ; XREF IN: 0xFFF1233A(Code_Near_Jump)
  FFF1235B  4745              cmp     r4, r5
  FFF1235D  2111              bne.b   loc_FFF1236E  ; XREF OUT: 0xFFF1236E:loc_FFF1236E
  FFF1235F  FB4243DA0000      mov.l   #byte_DA43, r4  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF12365  B4CC              movu.b  13h[r4], r4
  FFF12367  451403            cmp     3[r1], r4
  FFF1236A  2B04              ble.b   loc_FFF1236E  ; XREF OUT: 0xFFF1236E:loc_FFF1236E
  FFF1236C  F036              bset    #6, [r3].b
loc_FFF1236E:
  ; XREF IN: 0xFFF12347(Code_Near_Jump), 0xFFF1235D(Code_Near_Jump), 0xFFF1236A(Code_Near_Jump)
  FFF1236E  02                rts
