; ============================================================================
; Function: sub_FFF2168C
; Address:  0xFFF2168C - 0xFFF216C7 (size=59 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF216C7 (sub_FFF216C7) [Code_Near_Call]
; ============================================================================

sub_FFF2168C:
  ; XREF IN: 0xFFF7F274(Data_Offset)
  FFF2168C  7EA6              push.l  r6
  FFF2168E  39D0FF            bsr.w   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF21691  6616              mov.l   #1, r6
  FFF21693  6101              cmp     #0, r1
  FFF21695  2025              beq.b   loc_FFF216BA  ; XREF OUT: 0xFFF216BA:loc_FFF216BA
  FFF21697  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF2169D  5A45B105          movu.b  5B1h[r4], r5
  FFF216A1  6105              cmp     #0, r5
  FFF216A3  2117              bne.b   loc_FFF216BA  ; XREF OUT: 0xFFF216BA:loc_FFF216BA
  FFF216A5  FB223617F2FF      mov.l   #sub_FFF21736, r2  ; XREF OUT: 0xFFF21736:sub_FFF21736
  FFF216AB  FB12C716F2FF      mov.l   #sub_FFF216C7, r1  ; XREF OUT: 0xFFF216C7:sub_FFF216C7
  FFF216B1  6604              mov.l   #0, r4
  FFF216B3  75437D            mov.l   #7Dh, r3 ; '}'
  FFF216B6  399AD5            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF216B9  09                bra.s   loc_FFF216C2  ; XREF OUT: 0xFFF216C2:loc_FFF216C2
loc_FFF216BA:
  ; XREF IN: 0xFFF21695(Code_Near_Jump), 0xFFF216A3(Code_Near_Jump)
  FFF216BA  390D00            bsr.w   sub_FFF216C7  ; XREF OUT: 0xFFF216C7:sub_FFF216C7
  FFF216BD  6101              cmp     #0, r1
  FFF216BF  13                beq.s   loc_FFF216C2  ; XREF OUT: 0xFFF216C2:loc_FFF216C2
  FFF216C0  EF16              mov.l   r1, r6
loc_FFF216C2:
  ; XREF IN: 0xFFF216B9(Code_Near_Jump), 0xFFF216BF(Code_Near_Jump)
  FFF216C2  EF61              mov.l   r6, r1
  FFF216C4  3F6601            rtsd    #4, r6-r6
