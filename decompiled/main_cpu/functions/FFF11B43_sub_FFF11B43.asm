; ============================================================================
; Function: sub_FFF11B43
; Address:  0xFFF11B43 - 0xFFF11BCD (size=138 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11AF5 (sub_FFF11A7B) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF57A78 (sub_FFF57A78) [Code_Near_Call]
;   -> 0xFFF2800A (sub_FFF2800A) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF4F81C (sub_FFF4F81C) [Code_Near_Call]
; ============================================================================

sub_FFF11B43:
  ; XREF IN: 0xFFF11AF5(Code_Near_Call)
  FFF11B43  6E68              pushm   r6-r8
  FFF11B45  FB62362C0000      mov.l   #byte_2C36, r6  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11B4B  F16C2C            bclr    #4, 2Ch[r6].b
  FFF11B4E  FB823F2C0000      mov.l   #byte_2C3F, r8  ; XREF OUT: 0x00002C3F:byte_2C3F
  FFF11B54  EF17              mov.l   r1, r7
  FFF11B56  EF81              mov.l   r8, r1
  FFF11B58  66D3              mov.l   #0Dh, r3
  FFF11B5A  754220            mov.l   #20h, r2 ; ' '
  FFF11B5D  7F88              sstr.b
  FFF11B5F  FB124D2C0000      mov.l   #byte_2C4D, r1  ; XREF OUT: 0x00002C4D:byte_2C4D
  FFF11B65  754314            mov.l   #14h, r3
  FFF11B68  754220            mov.l   #20h, r2 ; ' '
  FFF11B6B  7F88              sstr.b
  FFF11B6D  6605              mov.l   #0, r5
  FFF11B6F  FB424C2C0000      mov.l   #byte_2C4C, r4  ; XREF OUT: 0x00002C4C:byte_2C4C
  FFF11B75  C345              mov.b   r5, [r4]
  FFF11B77  854D              mov.b   r5, 15h[r4]
  FFF11B79  FB12F4E90000      mov.l   #byte_E9F4, r1  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF11B7F  05F95E04          bsr.a   sub_FFF57A78  ; XREF OUT: 0xFFF57A78:sub_FFF57A78
  FFF11B83  6101              cmp     #0, r1
  FFF11B85  2143              bne.b   loc_FFF11BC8  ; XREF OUT: 0xFFF11BC8:loc_FFF11BC8
  FFF11B87  FB22F4E90000      mov.l   #byte_E9F4, r2  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF11B8D  EF81              mov.l   r8, r1
  FFF11B8F  6603              mov.l   #0, r3
  FFF11B91  05796401          bsr.a   sub_FFF2800A  ; XREF OUT: 0xFFF2800A:sub_FFF2800A
  FFF11B95  EF81              mov.l   r8, r1
  FFF11B97  66D2              mov.l   #0Dh, r2
  FFF11B99  05D19700          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF11B9D  F1642C            bset    #4, 2Ch[r6].b
  FFF11BA0  FB424C2C0000      mov.l   #byte_2C4C, r4  ; XREF OUT: 0x00002C4C:byte_2C4C
  FFF11BA6  C341              mov.b   r1, [r4]
  FFF11BA8  0574DC03          bsr.a   sub_FFF4F81C  ; XREF OUT: 0xFFF4F81C:sub_FFF4F81C
  FFF11BAC  5875              movu.b  [r7], r5
  FFF11BAE  59642C            movu.b  2Ch[r6], r4
  FFF11BB1  6865              shlr    #6, r5
  FFF11BB3  6435              and     #3, r5
  FFF11BB5  75243F            and     #3Fh, r4 ; '?'
  FFF11BB8  6C65              shll    #6, r5
  FFF11BBA  5754              or      r5, r4
  FFF11BBC  C7642C            mov.b   r4, 2Ch[r6]
  FFF11BBF  F475              btst    #5, [r7].b
  FFF11BC1  FCF5622C          bmgeu   #5, 2Ch[r6].b
  FFF11BC5  3F6803            rtsd    #0Ch, r6-r8
loc_FFF11BC8:
  ; XREF IN: 0xFFF11B85(Code_Near_Jump)
  FFF11BC8  F06C              bclr    #4, [r6].b
  FFF11BCA  3F6803            rtsd    #0Ch, r6-r8
