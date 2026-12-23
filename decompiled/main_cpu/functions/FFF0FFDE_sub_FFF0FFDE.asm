; ============================================================================
; Function: sub_FFF0FFDE
; Address:  0xFFF0FFDE - 0xFFF10000 (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F6A0 (sub_FFF0F487) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF10060 (sub_FFF10000) [Code_Near_Jump]
;   -> 0xFFF2149F (sub_FFF2149F) [Code_Near_Call]
; ============================================================================

sub_FFF0FFDE:
  ; XREF IN: 0xFFF0F6A0(Code_Near_Call)
  FFF0FFDE  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0FFE4  B251              movu.b  8[r5], r1
  FFF0FFE6  64F1              and     #0Fh, r1
  FFF0FFE8  0591E4FF          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF0FFEC  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0FFF2  F457              btst    #7, [r5].b
  FFF0FFF4  216C              bne.b   loc_FFF10060  ; XREF OUT: 0xFFF10060:loc_FFF10060
  FFF0FFF6  05A91401          bsr.a   sub_FFF2149F  ; XREF OUT: 0xFFF2149F:sub_FFF2149F
  FFF0FFFA  6101              cmp     #0, r1
  FFF0FFFC  2064              beq.b   loc_FFF10060  ; XREF OUT: 0xFFF10060:loc_FFF10060
  FFF0FFFE  6611              mov.l   #1, r1
