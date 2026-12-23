; ============================================================================
; Function: sub_FFF23188
; Address:  0xFFF23188 - 0xFFF231CF (size=71 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23188:
  ; XREF IN: 0xFFF7F524(Data_Offset)
  FFF23188  7EA6              push.l  r6
  FFF2318A  FB42E08C0000      mov.l   #byte_8CE0, r4  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF23190  B04D              movu.b  1[r4], r5
  FFF23192  6626              mov.l   #2, r6
  FFF23194  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF2319A  6602              mov.l   #0, r2
  FFF2319C  6105              cmp     #0, r5
  FFF2319E  2125              bne.b   loc_FFF231C3  ; XREF OUT: 0xFFF231C3:loc_FFF231C3
  FFF231A0  FB52DA8C0000      mov.l   #byte_8CDA, r5  ; XREF OUT: 0x00008CDA:byte_8CDA
  FFF231A6  FCF85F            bnot    #6, [r5].b
  FFF231A9  6603              mov.l   #0, r3
  FFF231AB  FB42DE8C0000      mov.l   #byte_8CDE, r4  ; XREF OUT: 0x00008CDE:byte_8CDE
  FFF231B1  C343              mov.b   r3, [r4]
  FFF231B3  6614              mov.l   #1, r4
  FFF231B5  399BBA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF231B8  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF231BE  F054              bset    #4, [r5].b
  FFF231C0  6616              mov.l   #1, r6
  FFF231C2  08                bra.s   loc_FFF231CA  ; XREF OUT: 0xFFF231CA:loc_FFF231CA
loc_FFF231C3:
  ; XREF IN: 0xFFF2319E(Code_Near_Jump)
  FFF231C3  6614              mov.l   #1, r4
  FFF231C5  6603              mov.l   #0, r3
  FFF231C7  3989BA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF231CA:
  ; XREF IN: 0xFFF231C2(Code_Near_Jump)
  FFF231CA  EF61              mov.l   r6, r1
  FFF231CC  3F6601            rtsd    #4, r6-r6
