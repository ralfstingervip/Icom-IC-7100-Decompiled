; ============================================================================
; Function: sub_17EC
; Address:  0x000017EC - 0x0000183E (size=82 bytes, chunks=1)
; Callees (1):
;   -> 0x0000183E (sub_183E) [Code_Near_Call]
; ============================================================================

sub_17EC:
  000017EC  01206DF4          stm.l   er4-er6, @-sp
  000017F0  1B97              subs    #4, sp
  000017F2  1855              sub.b   r5h, r5h
  000017F4  0C5E              mov.b   r5h, r6l
  000017F6  7A0400FFE0FC      mov.l   #unk_FFE0FC, er4  ; XREF OUT: 0x00FFE0FC:unk_FFE0FC
  000017FC  FD03              mov.b   #3, r5l
  000017FE  1750              extu.w  r0
  00001800  0D0D              mov.w   r0, e5
loc_1802:
  ; XREF IN: 0x00001832(Code_Near_Jump)
  00001802  F80A              mov.b   #0xA, r0l
  00001804  50D0              mulxu.b r5l, r0
  00001806  1770              extu.l  er0
  00001808  0AC0              add.l   er4, er0
  0000180A  6F010508          mov.w   @(0x508:16,er0), r1
  0000180E  1D1D              cmp.w   r1, e5
  00001810  461A              bne     loc_182C:8  ; XREF OUT: 0x0000182C:loc_182C
  00001812  0CD8              mov.b   r5l, r0l
  00001814  1750              extu.w  r0
  00001816  69F0              mov.w   r0, @sp
  00001818  F803              mov.b   #3, r0l
  0000181A  6EF80002          mov.b   r0l, @(4+var_2:16,sp)
  0000181E  0FF0              mov.l   sp, er0
  00001820  551C              bsr     sub_183E:8  ; XREF OUT: 0x0000183E:sub_183E
  00001822  6E790002          mov.b   @(4+var_2:16,sp), r1l
  00001826  4604              bne     loc_182C:8  ; XREF OUT: 0x0000182C:loc_182C
  00001828  FE01              mov.b   #1, r6l
  0000182A  4008              bra     loc_1834:8  ; XREF OUT: 0x00001834:loc_1834
loc_182C:
  ; XREF IN: 0x00001810(Code_Near_Jump), 0x00001826(Code_Near_Jump)
  0000182C  1A0D              dec.b   r5l
  0000182E  0A05              inc.b   r5h
  00001830  A503              cmp.b   #3, r5h
  00001832  43CE              bls     loc_1802:8  ; XREF OUT: 0x00001802:loc_1802
loc_1834:
  ; XREF IN: 0x0000182A(Code_Near_Jump)
  00001834  0CE8              mov.b   r6l, r0l
  00001836  0B97              adds    #4, sp
  00001838  01206D76          ldm.l   @sp+, er4-er6
  0000183C  5470              rts
