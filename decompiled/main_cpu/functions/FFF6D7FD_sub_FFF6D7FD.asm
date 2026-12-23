; ============================================================================
; Function: sub_FFF6D7FD
; Address:  0xFFF6D7FD - 0xFFF6D847 (size=74 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6DC48 (sub_FFF6DA93) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; ============================================================================

sub_FFF6D7FD:
  ; XREF IN: 0xFFF6DC48(Code_Near_Call)
  FFF6D7FD  6E6A              pushm   r6-r10
  FFF6D7FF  EF1A              mov.l   r1, r10
  FFF6D801  EF29              mov.l   r2, r9
  FFF6D803  EF37              mov.l   r3, r7
  FFF6D805  EF48              mov.l   r4, r8
  FFF6D807  05F084FC          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF6D80B  FB42B4200100      mov.l   #byte_120B4, r4  ; XREF OUT: 0x000120B4:byte_120B4
  FFF6D811  CC45              mov.b   [r4], r5
  FFF6D813  6616              mov.l   #1, r6
  FFF6D815  6105              cmp     #0, r5
  FFF6D817  2127              bne.b   loc_FFF6D83E  ; XREF OUT: 0xFFF6D83E:loc_FFF6D83E
  FFF6D819  F84401            mov.b   #1, [r4]
  FFF6D81C  FB42BB200100      mov.l   #byte_120BB, r4  ; XREF OUT: 0x000120BB:byte_120BB
  FFF6D822  C347              mov.b   r7, [r4]
  FFF6D824  FB42BC200100      mov.l   #byte_120BC, r4  ; XREF OUT: 0x000120BC:byte_120BC
  FFF6D82A  C348              mov.b   r8, [r4]
  FFF6D82C  FB42CE880000      mov.l   #byte_88CE, r4  ; XREF OUT: 0x000088CE:byte_88CE
  FFF6D832  FB5264260000      mov.l   #byte_2664, r5  ; XREF OUT: 0x00002664:byte_2664
  FFF6D838  D349              mov.w   r9, [r4]
  FFF6D83A  E35A              mov.l   r10, [r5]
  FFF6D83C  6606              mov.l   #0, r6
loc_FFF6D83E:
  ; XREF IN: 0xFFF6D817(Code_Near_Jump)
  FFF6D83E  05D684FC          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF6D842  EF61              mov.l   r6, r1
  FFF6D844  3F6A05            rtsd    #14h, r6-r10
