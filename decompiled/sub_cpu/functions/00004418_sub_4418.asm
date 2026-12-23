; ============================================================================
; Function: sub_4418
; Address:  0x00004418 - 0x00004462 (size=74 bytes, chunks=1)
; Callers (1):
;   <- 0x00005A2C (sub_59CC) [Code_Near_Call]
; Callees (1):
;   -> 0x00005FA0 (sub_5FA0) [Code_Near_Call]
; ============================================================================

sub_4418:
  ; XREF IN: 0x00005A2C(Code_Near_Call)
  00004418  01206DF4          stm.l   er4-er6, @-sp
  0000441C  0C96              mov.b   r1l, r6h
  0000441E  0C01              mov.b   r0h, r1h
  00004420  1AD5              sub.l   er5, er5
  00004422  0C8D              mov.b   r0l, r5l
  00004424  1075              shll.l  #2, er5
  00004426  1035              shll.l  er5
  00004428  7A15000061D4      add.l   #0x61D4, er5
  0000442E  1A80              sub.l   er0, er0
  00004430  0C18              mov.b   r1h, r0l
  00004432  1070              shll.l  #2, er0
  00004434  7A10000061BC      add.l   #0x61BC, er0
  0000443A  0F84              mov.l   er0, er4
  0000443C  680E              mov.b   @er0, r6l
  0000443E  01006951          mov.l   @er5, er1
  00004442  689E              mov.b   r6l, @er1
  00004444  6E010001          mov.b   @(1:16,er0), r1h
  00004448  01006F500004      mov.l   @(4:16,er5), er0
  0000444E  6881              mov.b   r1h, @er0
  00004450  A601              cmp.b   #1, r6h
  00004452  4608              bne     loc_445C:8  ; XREF OUT: 0x0000445C:loc_445C
  00004454  6F400002          mov.w   @(2:16,er4), r0
  00004458  5E005FA0          jsr     sub_5FA0:24  ; XREF OUT: 0x00005FA0:sub_5FA0
loc_445C:
  ; XREF IN: 0x00004452(Code_Near_Jump)
  0000445C  01206D76          ldm.l   @sp+, er4-er6
  00004460  5470              rts
