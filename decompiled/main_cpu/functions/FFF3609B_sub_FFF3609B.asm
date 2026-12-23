; ============================================================================
; Function: sub_FFF3609B
; Address:  0xFFF3609B - 0xFFF360BE (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35D8B (sub_FFF35D6D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF365A3 (sub_FFF365A3) [Code_Near_Jump]
; ============================================================================

sub_FFF3609B:
  ; XREF IN: 0xFFF35D8B(Code_Near_Call)
  FFF3609B  FB42E8D50000      mov.l   #byte_D5E8, r4  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF360A1  5843              movu.b  [r4], r3
  FFF360A3  FB52D973F8FF      mov.l   #unk_FFF873D9, r5  ; XREF OUT: 0xFFF873D9:unk_FFF873D9
  FFF360A9  6C43              shll    #4, r3
  FFF360AB  FEC352            movu.b  [r3, r5], r2
  FFF360AE  FB4250340000      mov.l   #byte_3450, r4  ; XREF OUT: 0x00003450:byte_3450
  FFF360B4  454207            cmp     7[r4], r2
  FFF360B7  16                beq.s   loc_FFF360BD  ; XREF OUT: 0xFFF360BD:loc_FFF360BD
  FFF360B8  6671              mov.l   #7, r1
  FFF360BA  38E904            bra.w   sub_FFF365A3  ; XREF OUT: 0xFFF365A3:sub_FFF365A3
loc_FFF360BD:
  ; XREF IN: 0xFFF360B7(Code_Near_Jump)
  FFF360BD  02                rts
