; ============================================================================
; Function: sub_FFF03794
; Address:  0xFFF03794 - 0xFFF037BC (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF09CB7 (sub_FFF09CB5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF047C3 (sub_FFF047C3) [Code_Near_Call]
; ============================================================================

sub_FFF03794:
  ; XREF IN: 0xFFF09CB7(Code_Near_Call)
  FFF03794  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF0379A  B1C5              movu.b  6[r4], r5
  FFF0379C  6613              mov.l   #1, r3
  FFF0379E  6105              cmp     #0, r5
  FFF037A0  2119              bne.b   loc_FFF037B9  ; XREF OUT: 0xFFF037B9:loc_FFF037B9
  FFF037A2  B8C2              movu.w  4[r4], r2
  FFF037A4  FB5241CCF7FF      mov.l   #unk_FFF7CC41, r5  ; XREF OUT: 0xFFF7CC41:unk_FFF7CC41
  FFF037AA  6C32              shll    #3, r2
  FFF037AC  FEC251            movu.b  [r2, r5], r1
  FFF037AF  6101              cmp     #0, r1
  FFF037B1  10                beq.s   loc_FFF037B9  ; XREF OUT: 0xFFF037B9:loc_FFF037B9
  FFF037B2  6612              mov.l   #1, r2
  FFF037B4  390F10            bsr.w   sub_FFF047C3  ; XREF OUT: 0xFFF047C3:sub_FFF047C3
  FFF037B7  6603              mov.l   #0, r3
loc_FFF037B9:
  ; XREF IN: 0xFFF037A0(Code_Near_Jump), 0xFFF037B1(Code_Near_Jump)
  FFF037B9  EF31              mov.l   r3, r1
  FFF037BB  02                rts
