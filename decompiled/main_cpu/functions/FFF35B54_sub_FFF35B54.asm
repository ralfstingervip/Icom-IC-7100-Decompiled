; ============================================================================
; Function: sub_FFF35B54
; Address:  0xFFF35B54 - 0xFFF35BB5 (size=97 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF22374 (sub_FFF22362) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4C9CA (sub_FFF4C9CA) [Code_Near_Call]
;   -> 0xFFF35C5F (sub_FFF35C5F) [Code_Near_Call]
;   -> 0xFFF35C98 (sub_FFF35C98) [Code_Near_Call]
; ============================================================================

sub_FFF35B54:
  ; XREF IN: 0xFFF22374(Code_Near_Call)
  FFF35B54  7EA6              push.l  r6
  FFF35B56  6601              mov.l   #0, r1
  FFF35B58  05726E01          bsr.a   sub_FFF4C9CA  ; XREF OUT: 0xFFF4C9CA:sub_FFF4C9CA
  FFF35B5C  6616              mov.l   #1, r6
loc_FFF35B5E:
  ; XREF IN: 0xFFF35B6C(Code_Near_Jump)
  FFF35B5E  EF61              mov.l   r6, r1
  FFF35B60  39FF00            bsr.w   sub_FFF35C5F  ; XREF OUT: 0xFFF35C5F:sub_FFF35C5F
  FFF35B63  6101              cmp     #0, r1
  FFF35B65  11                beq.s   loc_FFF35B6E  ; XREF OUT: 0xFFF35B6E:loc_FFF35B6E
  FFF35B66  6216              add     #1, r6
  FFF35B68  5B66              movu.b  r6, r6
  FFF35B6A  61A6              cmp     #0Ah, r6
  FFF35B6C  29F2              blt.b   loc_FFF35B5E  ; XREF OUT: 0xFFF35B5E:loc_FFF35B5E
loc_FFF35B6E:
  ; XREF IN: 0xFFF35B65(Code_Near_Jump), 0xFFF35B91(Code_Near_Jump)
  FFF35B6E  6016              sub     #1, r6
  FFF35B70  5B66              movu.b  r6, r6
  FFF35B72  6106              cmp     #0, r6
  FFF35B74  2B1F              ble.b   loc_FFF35B93  ; XREF OUT: 0xFFF35B93:loc_FFF35B93
  FFF35B76  EF65              mov.l   r6, r5
  FFF35B78  FB1217BC0000      mov.l   #byte_BC17, r1  ; XREF OUT: 0x0000BC17:byte_BC17
  FFF35B7E  751524            mul     #24h, r5 ; '$'
  FFF35B81  FF2215            add     r1, r5, r2
  FFF35B84  716501            add     #1, r6, r5
  FFF35B87  751524            mul     #24h, r5 ; '$'
  FFF35B8A  4B51              add     r5, r1
  FFF35B8C  754324            mov.l   #24h, r3 ; '$'
  FFF35B8F  7F8F              smovf
  FFF35B91  2EDD              bra.b   loc_FFF35B6E  ; XREF OUT: 0xFFF35B6E:loc_FFF35B6E
loc_FFF35B93:
  ; XREF IN: 0xFFF35B74(Code_Near_Jump)
  FFF35B93  6611              mov.l   #1, r1
  FFF35B95  390301            bsr.w   sub_FFF35C98  ; XREF OUT: 0xFFF35C98:sub_FFF35C98
  FFF35B98  6601              mov.l   #0, r1
  FFF35B9A  39FE00            bsr.w   sub_FFF35C98  ; XREF OUT: 0xFFF35C98:sub_FFF35C98
  FFF35B9D  FB42C8B10000      mov.l   #byte_B1C8, r4  ; XREF OUT: 0x0000B1C8:byte_B1C8
  FFF35BA3  5845              movu.b  [r4], r5
  FFF35BA5  FB4214BC0000      mov.l   #byte_BC14, r4  ; XREF OUT: 0x0000BC14:byte_BC14
  FFF35BAB  C345              mov.b   r5, [r4]
  FFF35BAD  804D              mov.b   r5, 1[r4]
  FFF35BAF  3C4201            mov.b   #1, 2[r4]
  FFF35BB2  3F6601            rtsd    #4, r6-r6
